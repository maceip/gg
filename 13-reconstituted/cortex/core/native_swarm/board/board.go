// Package board reconstitutes
// google3/third_party/jetski/cortex/core/native_swarm/board and nativeswarm:
// the shared multi-agent medium — a rate-limited, channel-scoped,
// cursor-tracked log with terminal kill semantics.
//
// Recovered invariants encoded here:
//   - board kinds: decision|failure|review|stuck|quota|error|fyi
//   - "a killed worker cannot be revived" / "you were killed and cannot
//     add workers"
//   - MemberState.CatchUp / FastForwardAuthor read cursors
//   - ValidateCoordinator: exactly one coordinator
package board

import (
	"fmt"
	"sort"
	"sync"
	"time"
)

// MessageKind — `json:"kind" jsonschema:"enum=decision,..."` recovered set.
type MessageKind string

const (
	KindDecision MessageKind = "decision"
	KindFailure  MessageKind = "failure"
	KindReview   MessageKind = "review"
	KindStuck    MessageKind = "stuck"
	KindQuota    MessageKind = "quota"
	KindError    MessageKind = "error"
	KindFyi      MessageKind = "fyi"
)

var kinds = map[MessageKind]bool{
	KindDecision: true, KindFailure: true, KindReview: true, KindStuck: true,
	KindQuota: true, KindError: true, KindFyi: true,
}

// Message — one board post (`board.jsonl` line).
type Message struct {
	Seq     int         `json:"seq"`
	Author  string      `json:"author"`
	Kind    MessageKind `json:"kind"`
	Text    string      `json:"text"`
	Channel string      `json:"channel"`
	At      time.Time   `json:"at"`
}

// Member — a swarm member with its read cursor.
type Member struct {
	Name        string   `json:"name"`
	Role        string   `json:"role"`
	Model       string   `json:"model"`
	State       string   `json:"state"`
	Killed      bool     `json:"killed"`
	HomeChannel string   `json:"homeChannel"`
	Channels    []string `json:"channels"`
	ReadHead    int      `json:"readHead"` // MemberState.CatchUp cursor
}

// MarkKilled — board.(*Member).MarkKilled: terminal.
func (m *Member) MarkKilled() {
	m.Killed = true
	if m.State != "errored" {
		m.State = "canceling"
	}
}

// Live — board.(*Member).Live.
func (m *Member) Live() bool { return !m.Killed && m.State != "errored" }

// Sees — board.(*Member).Sees.
func (m *Member) Sees(msg Message) bool {
	for _, ch := range m.Channels {
		if ch == msg.Channel && msg.Seq > m.ReadHead {
			return true
		}
	}
	return false
}

// Store — the backend seam recovered as nativeswarm.chooseBackend +
// board/filestore: the swarm's board is a pluggable store (`unknown board
// backend %q, from a newer version`). The in-process Board below is the
// default ("memory") backend; abbstore implements the networked one
// (the reconstitution's stand-in for the compiled-out Spanner board).
type Store interface {
	Swarm() string
	AddMember(Member) error
	SetCoordinator(name string) error
	Coordinator() string
	Roster() []string
	MarkKilled(name string) error
	Post(author string, kind MessageKind, text, channel string) (Message, error)
	Read(member string) ([]Message, error)
	UnreadCount(member string) int
	MessageCount() int
	Messages() []Message
}

// BackendOptions — what chooseBackend needs to construct a store. SwarmID
// is the identity for in-process boards and the title for networked ones;
// URL/Key/StatePath configure a networked backend (abb).
type BackendOptions struct {
	SwarmID   string
	URL       string
	Key       string
	StatePath string
}

// Backend kinds. The chooser itself is nativeswarm.ChooseBackend, mirroring
// nativeswarm.chooseBackend in the binary (the tool package sits above the
// board and its stores, so it can see every backend).
const (
	BackendMemory = "memory"
	BackendAbb    = "abb"
)

// BackendMemoryDefault is the default backend kind ("" selects it).
const BackendMemoryDefault = ""

// Board — the shared medium.
type Board struct {
	mu          sync.Mutex
	SwarmID     string
	messages    []Message
	members     map[string]*Member
	coordinator string
	limiter     *RateLimiter
}

// New board with a rate limiter (recovered default 60 posts/min).
func New(swarmID string) *Board {
	if swarmID == "" {
		swarmID = fmt.Sprintf("swarm-%d", time.Now().UnixNano()&0xffffff)
	}
	return &Board{
		SwarmID: swarmID,
		members: map[string]*Member{},
		limiter: NewRateLimiter(60),
	}
}

// AddMember — ValidateAddMembers / ValidateAddLocal: no duplicates.
func (b *Board) AddMember(m Member) error {
	b.mu.Lock()
	defer b.mu.Unlock()
	if _, ok := b.members[m.Name]; ok {
		return fmt.Errorf("failed to add %q to the swarm: duplicate", m.Name)
	}
	if m.HomeChannel == "" {
		m.HomeChannel = m.Name
	}
	if len(m.Channels) == 0 {
		m.Channels = []string{m.HomeChannel, "main"}
	}
	b.members[m.Name] = &m
	return nil
}

// SetCoordinator — ValidateCoordinator: exactly one.
func (b *Board) SetCoordinator(name string) error {
	b.mu.Lock()
	defer b.mu.Unlock()
	if b.coordinator != "" && b.coordinator != name {
		return fmt.Errorf("swarm in %s already has coordinator %q", b.SwarmID, b.coordinator)
	}
	b.coordinator = name
	return nil
}

// Coordinator name ("" if none).
func (b *Board) Coordinator() string {
	b.mu.Lock()
	defer b.mu.Unlock()
	return b.coordinator
}

// Swarm — the Store accessor for the swarm identity.
func (b *Board) Swarm() string { return b.SwarmID }

// MessageCount — exact message total (Store).
func (b *Board) MessageCount() int {
	b.mu.Lock()
	defer b.mu.Unlock()
	return len(b.messages)
}

// Roster — (*Roster).SortedNames.
func (b *Board) Roster() []string {
	b.mu.Lock()
	defer b.mu.Unlock()
	out := make([]string, 0, len(b.members))
	for n := range b.members {
		out = append(out, n)
	}
	sort.Strings(out)
	return out
}

// MarkKilled — board.(*Member).MarkKilled by name.
func (b *Board) MarkKilled(name string) error {
	b.mu.Lock()
	defer b.mu.Unlock()
	m, ok := b.members[name]
	if !ok {
		return fmt.Errorf("agent %q not found in conversation directory", name)
	}
	m.MarkKilled()
	return nil
}

// Post — ValidatePost / ValidatePostChannel / RateLimiter.Allow. Killed
// members cannot post ("you were killed and cannot add workers").
func (b *Board) Post(author string, kind MessageKind, text, channel string) (Message, error) {
	b.mu.Lock()
	defer b.mu.Unlock()
	if !kinds[kind] {
		return Message{}, fmt.Errorf("unknown message kind %q", kind)
	}
	m, ok := b.members[author]
	if !ok {
		return Message{}, fmt.Errorf("agent %q not found", author)
	}
	if m.Killed {
		return Message{}, fmt.Errorf("you were killed and cannot add workers")
	}
	if channel == "" {
		channel = m.HomeChannel
	}
	if !b.limiter.Allow(time.Now()) {
		return Message{}, fmt.Errorf("board rate limit exceeded")
	}
	msg := Message{Seq: len(b.messages) + 1, Author: author, Kind: kind,
		Text: text, Channel: channel, At: time.Now().UTC()}
	b.messages = append(b.messages, msg)
	return msg, nil
}

// Read — readBoardTool: returns unread messages on the member's home channel
// and advances the cursor. "[board] new messages call on you; read_board
// before ending your turn."
func (b *Board) Read(name string) ([]Message, error) {
	b.mu.Lock()
	defer b.mu.Unlock()
	m, ok := b.members[name]
	if !ok {
		return nil, fmt.Errorf("agent %q not found", name)
	}
	var unseen []Message
	for _, x := range b.messages {
		if x.Channel == m.HomeChannel && x.Seq > m.ReadHead && x.Author != name {
			unseen = append(unseen, x)
		}
	}
	if len(unseen) > 0 {
		m.ReadHead = unseen[len(unseen)-1].Seq
	}
	return unseen, nil
}

// UnreadCount — (*View).Unread / AnyUnread.
func (b *Board) UnreadCount(name string) int {
	b.mu.Lock()
	defer b.mu.Unlock()
	m, ok := b.members[name]
	if !ok {
		return 0
	}
	n := 0
	for _, x := range b.messages {
		if m.Sees(x) {
			n++
		}
	}
	return n
}

// Messages snapshot (for serving).
func (b *Board) Messages() []Message {
	b.mu.Lock()
	defer b.mu.Unlock()
	out := make([]Message, len(b.messages))
	copy(out, b.messages)
	return out
}

// RateLimiter — board.(*RateLimiter).Allow: posts per minute.
type RateLimiter struct {
	PerMinute int
	stamps    []time.Time
}

// NewRateLimiter with a per-minute cap.
func NewRateLimiter(perMinute int) *RateLimiter {
	return &RateLimiter{PerMinute: perMinute}
}

// Allow consumes a slot if available.
func (r *RateLimiter) Allow(now time.Time) bool {
	cutoff := now.Add(-time.Minute)
	kept := r.stamps[:0]
	for _, t := range r.stamps {
		if t.After(cutoff) {
			kept = append(kept, t)
		}
	}
	r.stamps = kept
	if len(r.stamps) >= r.PerMinute {
		return false
	}
	r.stamps = append(r.stamps, now)
	return true
}
