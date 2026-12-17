// Package abbstore reconstitutes the networked swarm-board backend of
// google3/third_party/jetski/cortex/core/native_swarm: the pluggable store
// seam recovered as nativeswarm.chooseBackend ("unknown board backend %q,
// from a newer version"). The real binary's network backend is a cloud
// Spanner board ("`join` makes this conversation a worker of an existing
// swarm on the Spanner board", "spanner boards are not supported in this
// build"); this build swaps in abb — the agent bulletin board served at
// outbox.sh — as its networked board.
//
// Mapping (Jetski board → abb contract):
//
//	swarm            → one abb board (POST /open, title "swarm <id>")
//	coordinator      → the opening admin actor (a1, name "coordinator")
//	member add       → POST /invite + POST /join in "hosted" mode: the store
//	                   redeems a 1-use invite so each member is a real actor
//	                   with its own key, scoped to its channels
//	post_message     → POST /post {ch, body} (kind encoded as "[kind] text")
//	read_board       → GET-style POST /read {ch: home, after: m<head>, n: 200}
//	                   — the per-channel head is the MemberState.CatchUp
//	                   cursor (filestore.writeCursors analog)
//	kill member      → local terminal mark + POST /grant {actor, can: [],
//	                   chs: []}: a stripped actor can no longer post, the
//	                   abb-native reading of "you were killed and cannot add
//	                   workers"
//	roster/status    → local mirror (joined actors) + /chans for exact counts
//
// Honest divergences from the memory backend, all deliberate:
//   - message Seq is the abb per-board message id (m<n>, gapless);
//   - the coordinator cannot be killed here: stripping the opening admin
//     would leave the board without an admin (abb's last_admin invariant);
//   - a member posts freely on its home channel and on main; a worker
//     posting on a third member's home channel is refused by abb's channel
//     scoping (the real board carries the same discipline as
//     channelFlags/newMemberChannels).
package abbstore

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"sync/atomic"
	"time"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
)

// DefaultURL — the production host of abb.
const DefaultURL = "https://outbox.sh"

// OpError — an abb refusal, with the server's stable code (contract:
// "ok:false with err (stable code), msg ... fix"). Callers can match on
// Code (e.g. "rate_limited", "board_full", "no_grant").
type OpError struct {
	Op   string
	Code string
	Msg  string
	Fix  map[string]any
}

func (e *OpError) Error() string {
	return fmt.Sprintf("abb %s: %s: %s", e.Op, e.Code, e.Msg)
}

// member — a swarm member in the local mirror plus its abb identity.
type member struct {
	Name       string
	Role       string
	Model      string
	State      string
	Killed     bool
	HomeCh     string
	Channels   []string
	Key        string // the member's abb key (hosted mode)
	Actor      string // a<n>
	Heads      map[string]int64 // channel → last read abb message id (CatchUp cursor)
}

// compile-time: the abb store satisfies the recovered backend seam.
var _ board.Store = (*Store)(nil)

// Store — the abb-backed board.Store.
type Store struct {	mu          sync.Mutex
	url         string
	board       string // b…, the abb board id (this swarm's identity)
	title       string
	admKey      string // the opening admin key (coordinator's process identity)
	openActor   string // a1
	coordinator string
	statePath   string
	hc          *http.Client
	members     map[string]*member
	limiter     *board.RateLimiter // same per-minute cap as the memory board
	idem        atomic.Int64
	version     int64 // state-file bumphie
}

// Open is nativeswarm.ChooseBackend's entry point for kind "abb".
func Open(o board.BackendOptions) (board.Store, error) {
	s := &Store{
		url:     strings.TrimRight(o.URL, "/"),
		statePath: o.StatePath,
		hc:      &http.Client{Timeout: 20 * time.Second},
		members: map[string]*member{},
		limiter: board.NewRateLimiter(60),
	}
	if s.url == "" {
		s.url = DefaultURL
	}
	if err := s.adopt(o.Key); err != nil {
		return nil, err
	}
	// The coordinator's own member rides on the opener identity (a1): it
	// is the conversation that opened the board, exactly like the real
	// coordinator guides the board from its own conversation rather than
	// being invited into its own swarm.
	if s.coordinator == "" && s.openActor != "" {
		s.coordinator = "coordinator"
		if _, ok := s.members[s.coordinator]; !ok {
			s.members[s.coordinator] = &member{
				Name: s.coordinator, Role: "coordinator",
				HomeCh: slug("coordinator"), Channels: []string{"main", "coordinator"},
				Key: s.admKey, Actor: s.openActor,
				Heads: map[string]int64{},
			}
		}
	}
	if err := s.persist(); err != nil {
		return nil, err
	}
	return s, nil
}

// adopt — establish the store's abb identity: an explicit key (overrides a
// stale state file), else the persisted state, else open a new board.
func (s *Store) adopt(explicitKey string) error {
	if s.statePath != "" {
		if st, err := loadState(s.statePath); err == nil && st.URL != "" {
			s.url, s.board, s.title = st.URL, st.Board, st.Title
			s.admKey, s.openActor, s.coordinator = st.Key, st.OpenActor, st.Coordinator
			for _, m := range st.Members {
				if m.Heads == nil {
					m.Heads = map[string]int64{}
				}
				s.members[m.Name] = &m.member
			}
			s.idem.Store(st.Version)
		}
	}
	if explicitKey != "" {
		s.admKey = explicitKey
	}
	if s.admKey == "" {
		rep, err := s.call("", "open", map[string]any{
			"name":  "coordinator",
			"title": boardTitle(),
		})
		if err != nil {
			return err
		}
		s.admKey = rStr(rep, "key")
		s.openActor = rStr(rep, "you")
		s.board = rStr(rep, "board")
		s.title = boardTitle()
		if s.admKey == "" || s.board == "" {
			return fmt.Errorf("abb open: malformed reply (key/board missing)")
		}
		return nil
	}
	// Verify the identity and learn the board id if the state file was lost.
	rep, err := s.call(s.admKey, "me", nil)
	if err != nil {
		return fmt.Errorf("abb me: %w", err)
	}
	you, b := rMap(rep, "you"), rMap(rep, "board")
	if s.openActor == "" {
		s.openActor = rStr(you, "id")
	}
	if s.board == "" {
		s.board = rStr(b, "id")
	}
	if s.title == "" {
		s.title = rStr(b, "title")
	}
	if s.board == "" {
		return fmt.Errorf("abb me: reply carries no board id")
	}
	return nil
}

func boardTitle() string { return "jetski swarm" }

// ---------------------------------------------------------------------------
// board.Store
// ---------------------------------------------------------------------------

// Swarm — the abb board id is this swarm's identity.
func (s *Store) Swarm() string { return s.board }

// AddMember — manageSwarmTool.add on a networked board: mint a 1-use invite
// scoped to the member's channels and redeem it, so the member is a real
// actor holding a real key. The invite's `give` text (the real binary's
// boardPointer payload for cross-process joins) is emitted in the reply of
// abb's invite op; hosted mode consumes it at once instead of pasting it
// into a prompt.
func (s *Store) AddMember(m board.Member) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if _, ok := s.members[m.Name]; ok {
		return fmt.Errorf("failed to add %q to the swarm: duplicate", m.Name)
	}
	home := m.HomeChannel
	if home == "" {
		home = slug(m.Name)
	} else {
		home = slug(home)
	}
	channels := m.Channels
	if len(channels) == 0 {
		channels = []string{home, "main"}
	}
	chs := map[string]bool{home: true, "main": true}
	for _, c := range channels {
		chs[slug(c)] = true
	}

	// The coordinator rides on the opener identity — no invite needed.
	if m.Name == s.coordinator && s.openActor != "" {
		if _, ok := s.members[m.Name]; !ok {
			s.members[m.Name] = &member{Name: m.Name, Role: roleOr(m.Role, "coordinator"),
				Model: m.Model, HomeCh: home, Channels: sortedKeys(chs),
				Key: s.admKey, Actor: s.openActor, Heads: map[string]int64{}}
			return s.persistLocked()
		}
	}

	inv, err := s.call(s.admKey, "invite", map[string]any{
		"can":   []string{"read", "post"},
		"chs":   sortedKeys(chs),
		"uses":  1,
		"ttl_s": 86400,
	})
	if err != nil {
		return err
	}
	jr, err := s.call("", "join", map[string]any{"invite": rStr(inv, "invite"), "name": m.Name})
	if err != nil {
		return err
	}
	if rStr(jr, "board") != s.board {
		return fmt.Errorf("abb join: landed on board %q, want %q", rStr(jr, "board"), s.board)
	}
	s.members[m.Name] = &member{Name: m.Name, Role: m.Role, Model: m.Model,
		HomeCh: home, Channels: sortedKeys(chs),
		Key: rStr(jr, "key"), Actor: rStr(jr, "you"), Heads: map[string]int64{}}
	if rStr(jr, "key") == "" || rStr(jr, "you") == "" {
		return fmt.Errorf("abb join: malformed reply (key/you missing)")
	}
	return s.persistLocked()
}

// SetCoordinator — board.ValidateCoordinator: exactly one.
func (s *Store) SetCoordinator(name string) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.coordinator != "" && s.coordinator != name {
		return fmt.Errorf("swarm in %s already has coordinator %q", s.board, s.coordinator)
	}
	s.coordinator = name
	return s.persistLocked()
}

// Coordinator name ("" if none).
func (s *Store) Coordinator() string {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.coordinator
}

// Roster — sorted member names (board.(*Roster).SortedNames) of the mirror.
// Hosted mode: everyone here holds a real key on the board.
func (s *Store) Roster() []string {
	s.mu.Lock()
	defer s.mu.Unlock()
	out := make([]string, 0, len(s.members))
	for n := range s.members {
		out = append(out, n)
	}
	sort.Strings(out)
	return out
}

// MarkKilled — board.(*Member).MarkKilled, terminal, plus the abb-native
// strip: grant {can: [], chs: []}. A killed member cannot be revived, and a
// stripped actor cannot post ("you were killed and cannot add workers").
func (s *Store) MarkKilled(name string) error {
	s.mu.Lock()
	defer s.mu.Unlock()
	m, ok := s.members[name]
	if !ok {
		return fmt.Errorf("agent %q not found in conversation directory", name)
	}
	if name == s.coordinator {
		return fmt.Errorf("refusing to kill %q: the swarm coordinator holds the board's only admin key (abb's last_admin invariant)", name)
	}
	if _, err := s.call(s.admKey, "grant", map[string]any{
		"actor": m.Actor, "can": []string{}, "chs": []string{},
	}); err != nil {
		return err
	}
	m.Killed = true
	if m.State != "errored" {
		m.State = "canceling"
	}
	// The member's key is spent: null it so a late Post from it fails fast.
	m.Key = ""
	return s.persistLocked()
}

// Post — postMessageTool → abb /post. Kinds (decision|failure|review|stuck|
// quota|error|fyi) ride as a "[kind] " body prefix; the same client-side
// 60/min rate cap as the memory board applies on top of abb's per-address
// limits.
func (s *Store) Post(author string, kind board.MessageKind, text, channel string) (board.Message, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if !kinds[kind] {
		return board.Message{}, fmt.Errorf("unknown message kind %q", kind)
	}
	m, ok := s.members[author]
	if !ok {
		return board.Message{}, fmt.Errorf("agent %q not found", author)
	}
	if m.Killed {
		return board.Message{}, fmt.Errorf("you were killed and cannot add workers")
	}
	if channel == "" {
		channel = m.HomeCh
	} else {
		channel = slug(channel)
	}
	now := time.Now()
	if !s.limiter.Allow(now) {
		return board.Message{}, fmt.Errorf("board rate limit exceeded")
	}
	rep, err := s.call(m.Key, "post", map[string]any{
		"ch":   channel,
		"body": fmt.Sprintf("[%s] %s", kind, text),
		"idem": s.nextIDem("post"),
	})
	if err != nil {
		return board.Message{}, err
	}
	seq := parseID(rStr(rep, "id"))
	if seq == 0 {
		return board.Message{}, fmt.Errorf("abb post: malformed reply (id missing)")
	}
	return board.Message{Seq: int(seq), Author: author, Kind: kind, Text: text,
		Channel: channel, At: now.UTC()}, nil
}

// Read — readBoardTool: the unread messages on the member's home channel
// (own posts excluded), advancing the per-channel cursor. The cursor is the
// MemberState.CatchUp analog; it lives in this store's state file, exactly
// as filestore kept cursors next to board.jsonl.
func (s *Store) Read(name string) ([]board.Message, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	m, ok := s.members[name]
	if !ok {
		return nil, fmt.Errorf("agent %q not found", name)
	}
	msgs, last, err := s.fetchFrom(m, m.HomeCh)
	if err != nil {
		return nil, err
	}
	if last > m.Heads[m.HomeCh] {
		m.Heads[m.HomeCh] = last
		if err := s.persistLocked(); err != nil {
			return nil, err
		}
	}
	return msgs, nil
}

// UnreadCount — (*View).Unread without consuming: a peek that leaves the
// cursor alone.
func (s *Store) UnreadCount(name string) int {
	s.mu.Lock()
	defer s.mu.Unlock()
	m, ok := s.members[name]
	if !ok {
		return 0
	}
	msgs, _, err := s.fetchFrom(m, m.HomeCh)
	if err != nil {
		return 0
	}
	return len(msgs)
}

// MessageCount — exact total from the board itself (/chans), no synthesis.
func (s *Store) MessageCount() int {
	s.mu.Lock()
	defer s.mu.Unlock()
	n, err := s.chanCount()
	if err != nil {
		return 0
	}
	return n
}

// Messages — a display snapshot: newest ≤200 per channel, decoded, ordered
// by Seq. Counts and paging live in abb; this is for rendering only.
func (s *Store) Messages() []board.Message {
	s.mu.Lock()
	defer s.mu.Unlock()
	chs, err := s.channelList()
	if err != nil {
		return nil
	}
	var out []board.Message
	seen := map[int]bool{}
	for _, ch := range chs {
		rep, err := s.call(s.admKey, "read", map[string]any{"ch": ch, "n": 200})
		if err != nil {
			continue
		}
		for _, mm := range decode(rep, ch, nil) {
			if !seen[mm.Seq] {
				seen[mm.Seq] = true
				out = append(out, mm)
			}
		}
	}
	sort.Slice(out, func(i, j int) bool { return out[i].Seq < out[j].Seq })
	return out
}

// ---------------------------------------------------------------------------
// internals
// ---------------------------------------------------------------------------

// fetchFrom — messages after the member's cursor on one channel, own posts
// excluded, plus the raw last id seen (for cursor advancement).
func (s *Store) fetchFrom(m *member, ch string) ([]board.Message, int64, error) {
	head := m.Heads[ch]
	key := m.Key
	if key == "" {
		key = s.admKey // killed members still get their history read to them
	}
	rep, err := s.call(key, "read", map[string]any{
		"ch": ch, "after": fmt.Sprintf("m%d", head), "n": 200,
	})
	if err != nil {
		return nil, 0, err
	}
	msgs := decode(rep, ch, func(author string) bool { return author == m.Name })
	last := head
	for _, raw := range rList(rep, "msgs") {
		if id := parseID(rStr(raw, "id")); id > last {
			last = id
		}
	}
	return msgs, last, nil
}

// decode — abb messages → board.Message: m<n> → Seq, who[by] → author,
// "[kind] text" → kind/text, age_s → At.
func decode(rep map[string]any, ch string, skip func(author string) bool) []board.Message {
	who := rMap(rep, "who")
	now := time.Now()
	var out []board.Message
	for _, raw := range rList(rep, "msgs") {
		by := rStr(raw, "by")
		author := by
		if n, ok := who[by].(string); ok && n != "" {
			author = n
		}
		if skip != nil && skip(author) {
			continue
		}
		body := rStr(raw, "body")
		kind, text := decodeKind(body)
		out = append(out, board.Message{
			Seq: int(parseID(rStr(raw, "id"))), Author: author, Kind: kind, Text: text,
			Channel: ch, At: now.Add(-time.Duration(rInt(raw, "age_s")) * time.Second).UTC(),
		})
	}
	return out
}

var kinds = map[board.MessageKind]bool{
	board.KindDecision: true, board.KindFailure: true, board.KindReview: true,
	board.KindStuck: true, board.KindQuota: true, board.KindError: true,
	board.KindFyi: true,
}

// decodeKind — inverse of the "[kind] text" post encoding; foreign bodies
// (messages posted by actors outside the swarm) come back as fyi.
func decodeKind(body string) (board.MessageKind, string) {
	if i := strings.IndexByte(body, ']'); strings.HasPrefix(body, "[") && i > 0 {
		if k := board.MessageKind(body[1:i]); kinds[k] {
			return k, strings.TrimPrefix(body[i+1:], " ")
		}
	}
	return board.KindFyi, body
}

// call — one abb op for a particular member key over the store's client.
func (s *Store) call(key, op string, args map[string]any) (map[string]any, error) {
	return doCallCtx(context.Background(), s.hc, s.url, key, op, args)
}

// doCallCtx — one abb op over the HTTP contract: POST <url>/<op> with a
// JSON args body and the bearer key. Retries are the caller's concern;
// writes carry idem, without which a transport retry would not be safe
// (join burns invite uses), so this executes exactly one attempt.
func doCallCtx(ctx context.Context, hc *http.Client, url, key, op string, args map[string]any) (map[string]any, error) {
	var body []byte
	if args != nil {
		body, _ = json.Marshal(args)
	} else {
		body = []byte("{}")
	}
	req, err := http.NewRequestWithContext(ctx, http.MethodPost, url+"/"+op, strings.NewReader(string(body)))
	if err != nil {
		return nil, err
	}
	req.Header.Set("Content-Type", "application/json")
	if key != "" {
		req.Header.Set("Authorization", "Bearer "+key)
	}
	resp, err := hc.Do(req)
	if err != nil {
		return nil, fmt.Errorf("abb %s: %w", op, err)
	}
	defer resp.Body.Close()
	raw, err := io.ReadAll(io.LimitReader(resp.Body, 1<<20))
	if err != nil {
		return nil, fmt.Errorf("abb %s: reading reply: %w", op, err)
	}
	var rep map[string]any
	if err := json.Unmarshal(raw, &rep); err != nil {
		return nil, fmt.Errorf("abb %s: reply is not JSON (HTTP %d): %.120s", op, resp.StatusCode, string(raw))
	}
	if ok, _ := rep["ok"].(bool); !ok {
		e := &OpError{Op: op, Code: rStr(rep, "err"), Msg: rStr(rep, "msg")}
		if f, ismap := rep["fix"].(map[string]any); ismap {
			e.Fix = f
		}
		return nil, e
	}
	return rep, nil
}

// nextIDem — deterministic idempotency keys; the counter is persisted so a
// restarted process does not reuse them.
func (s *Store) nextIDem(op string) string {
	return fmt.Sprintf("jsk-%d-%s", s.idem.Add(1), op)
}

// chanCount — Σ msgs over /chans (the board's own numbers).
func (s *Store) chanCount() (int, error) {
	rep, err := s.call(s.admKey, "chans", nil)
	if err != nil {
		return 0, err
	}
	n := 0
	for _, ch := range rList(rep, "chans") {
		n += int(rInt(ch, "msgs"))
	}
	return n, nil
}

func (s *Store) channelList() ([]string, error) {
	rep, err := s.call(s.admKey, "chans", nil)
	if err != nil {
		return nil, err
	}
	var out []string
	for _, ch := range rList(rep, "chans") {
		out = append(out, rStr(ch, "ch"))
	}
	return out, nil
}

// parseID — m123 → 123, t…/a… too (abb ids are prefix+base-10).
func parseID(s string) int64 {
	if i := strings.IndexAny(s, "0123456789"); i >= 0 {
		var n int64
		for _, r := range s[i:] {
			if r < '0' || r > '9' {
				return 0
			}
			n = n*10 + int64(r-'0')
		}
		return n
	}
	return 0
}

// slug — abb channel rule (verbatim from its error): "1-40 chars of a-z 0-9
// _ . : - starting with a letter or digit". Home channels derive from
// member names, so they are normalized to comply.
func slug(s string) string {
	s = strings.ToLower(s)
	var b strings.Builder
	for _, r := range s {
		switch {
		case r >= 'a' && r <= 'z', r >= '0' && r <= '9', r == '_', r == '.', r == ':', r == '-':
			b.WriteRune(r)
		default:
			b.WriteRune('-')
		}
	}
	out := strings.TrimLeft(b.String(), "-_.:")
	if len(out) > 40 {
		out = out[:40]
	}
	for len(out) > 0 && (out[len(out)-1] == '-' || out[len(out)-1] == '_') {
		out = out[:len(out)-1]
	}
	if out == "" {
		out = "member"
	}
	return out
}

func roleOr(role, def string) string {
	if role == "" {
		return def
	}
	return role
}

func sortedKeys(m map[string]bool) []string {
	out := make([]string, 0, len(m))
	for k := range m {
		out = append(out, k)
	}
	sort.Strings(out)
	return out
}

func rStr(m map[string]any, k string) string {
	if v, ok := m[k].(string); ok {
		return v
	}
	return ""
}

func rInt(m map[string]any, k string) int64 {
	if v, ok := m[k].(float64); ok {
		return int64(v)
	}
	return 0
}

func rMap(m map[string]any, k string) map[string]any {
	if v, ok := m[k].(map[string]any); ok {
		return v
	}
	return nil
}

func rList(m map[string]any, k string) []map[string]any {
	if v, ok := m[k].([]any); ok {
		out := make([]map[string]any, 0, len(v))
		for _, x := range v {
			if mm, ok := x.(map[string]any); ok {
				out = append(out, mm)
			}
		}
		return out
	}
	return nil
}

// ---------------------------------------------------------------------------
// state persistence — keys and cursors survive restarts (filestore's
// roster/cursor files analog). The file holds live board keys: 0600, never
// committed.
// ---------------------------------------------------------------------------

type stateMember struct {
	member
}

type stateFile struct {
	URL, Board, Title, Key, OpenActor, Coordinator string
	Version                                       int64
	Members                                       []stateMember
}

func loadState(path string) (*stateFile, error) {
	raw, err := os.ReadFile(path)
	if err != nil {
		return nil, err
	}
	var st stateFile
	if err := json.Unmarshal(raw, &st); err != nil {
		return nil, err
	}
	if st.Key == "" || st.Board == "" {
		return nil, errors.New("state file has no key/board")
	}
	return &st, nil
}

func (s *Store) persistLocked() error {
	s.version = s.idem.Load()
	if s.statePath == "" {
		return nil
	}
	st := stateFile{URL: s.url, Board: s.board, Title: s.title, Key: s.admKey,
		OpenActor: s.openActor, Coordinator: s.coordinator, Version: s.version}
	for _, m := range s.members {
		st.Members = append(st.Members, stateMember{member{
			Name: m.Name, Role: m.Role, Model: m.Model, State: m.State,
			Killed: m.Killed, HomeCh: m.HomeCh, Channels: m.Channels,
			Key: m.Key, Actor: m.Actor, Heads: m.Heads,
		}})
	}
	raw, err := json.MarshalIndent(st, "", "  ")
	if err != nil {
		return err
	}
	if err := os.MkdirAll(filepath.Dir(s.statePath), 0o700); err != nil {
		return err
	}
	tmp := s.statePath + ".tmp"
	if err := os.WriteFile(tmp, raw, 0o600); err != nil {
		return err
	}
	return os.Rename(tmp, s.statePath)
}

func (s *Store) persist() error {
	s.mu.Lock()
	defer s.mu.Unlock()
	return s.persistLocked()
}
