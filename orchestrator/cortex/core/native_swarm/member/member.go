// Package member reconstitutes the remote half of the native swarm: a
// worker on ANOTHER machine, joined to the shared board, claiming
// subagent tasks and executing them with a local engine. It embodies the
// recovered split — execution is always local (the agentmanager runs the
// worker), coordination crosses machines on the board:
//
//	"join makes this conversation a worker of an existing swarm on the
//	 Spanner board"
//	"Members on other machines may run as another identity"
//
// The original's cross-machine board was Spanner (compiled out of the
// shipped build: "spanner boards are not supported in this build"); the
// reconstitution's is abb, whose task contract carries the cross-machine
// liveness story in the board itself: claims are exclusive leases behind
// fences, checkpoints (notes) renew, a hard-killed worker's lease lapses
// to a successor, and stripping a killed member's grants ends its access
// server-side.
//
// Delivery semantics (the member's contract):
//   - success          → done {result}
//   - task failure     → checkpoint note + release {reason}; after three
//                        failures of the same task, block {ask} — a poison
//                        task waits for the lead instead of looping
//   - shutdown signal  → release {reason: shutting down}
//   - lease lost       → nothing to settle; the task is already back in
//                        the pool (fences are never reused)
//   - killed           → exit member.ErrKilled — never retried
package member

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"os"
	"path/filepath"
	"sync"
	"time"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board/abbstore"
)

// Defaults matching the abb contract (lease 1..3600s, events wait 0..50s).
const (
	DefaultIdleWait = 50 * time.Second
	DefaultLeaseTTL = 5 * time.Minute
)

// ErrKilled — the member's identity is no longer usable on the board:
// grants stripped (the server-enforced reading of "you were killed and
// cannot add workers") or the key itself dead. Never retried: the
// operator decides whether to rejoin with a fresh invite.
var ErrKilled = errors.New("member: killed on the board (grants stripped or key dead)")

// Task — a claimed task handed to a Runner.
type Task struct {
	ID, Title, Body string
}

// Runner executes one claimed task. note checkpoints the task on the
// board — "Include what the next worker needs to continue" — and renews
// the lease; call it at meaningful boundaries of a long run. An error
// return releases the task back to the pool with the reason.
type Runner interface {
	RunTask(ctx context.Context, t Task, note func(string) error) (string, error)
}

// FuncRunner adapts a function to Runner.
type FuncRunner func(ctx context.Context, t Task, note func(string) error) (string, error)

// RunTask implements Runner.
func (f FuncRunner) RunTask(ctx context.Context, t Task, note func(string) error) (string, error) {
	return f(ctx, t, note)
}

// Config — the member's operator surface (the flags behind
// `jetskictl member`).
type Config struct {
	URL        string        // abb base URL (default https://outbox.sh)
	Name       string        // identity other actors see (default: hostname)
	Key        string        // an existing board key — resume an identity
	Invite     string        // first-run join invite — redeem and keep the key
	StatePath  string        // identity file, 0600 ("" = don't persist)
	Labels     []string      // claim filter: match ANY listed label
	Session    string        // published on claim: where the live session lives
	IdleWait   time.Duration // parked events wait while idle (default 50s)
	LeaseTTL   time.Duration // requested lease per claim (default 5m)
	RenewEvery time.Duration // renewal cadence (default: lease/3, floor 250ms)
	MaxTasks   int           // exit after N processed tasks (0 = forever)
	Runner     Runner        // required
	Logf       func(string, ...any)
}

// Member — a joined remote worker.
type Member struct {
	cfg    Config
	client *abbstore.Client
	logf   func(string, ...any)

	mu     sync.Mutex
	actor  string
	board  string
	ack    int64          // events cursor while parked idle
	fails  map[string]int // task id → consecutive failures (block threshold)
}

// New — apply defaults. Identity is established in Run.
func New(cfg Config) *Member {
	if cfg.URL == "" {
		cfg.URL = abbstore.DefaultURL
	}
	if cfg.IdleWait <= 0 {
		cfg.IdleWait = DefaultIdleWait
	}
	if cfg.LeaseTTL <= 0 {
		cfg.LeaseTTL = DefaultLeaseTTL
	}
	if cfg.Logf == nil {
		cfg.Logf = func(string, ...any) {}
	}
	return &Member{cfg: cfg, logf: cfg.Logf, fails: map[string]int{}}
}

// Member identity, once Run has established it.
func (m *Member) Actor() string   { m.mu.Lock(); defer m.mu.Unlock(); return m.actor }
func (m *Member) BoardID() string { m.mu.Lock(); defer m.mu.Unlock(); return m.board }

// Run — establish identity, then claim/work forever (or MaxTasks).
func (m *Member) Run(ctx context.Context) error {
	if err := m.establish(); err != nil {
		return err
	}
	m.logf("member: %q (actor %s) on board %s at %s — claiming tasks",
		m.cfg.Name, m.Actor(), m.BoardID(), m.client.URL())
	processed, backoff := 0, 0
	for {
		if err := ctx.Err(); err != nil {
			return err
		}
		if m.cfg.MaxTasks > 0 && processed >= m.cfg.MaxTasks {
			return nil
		}
		task, err := m.client.Claim(m.cfg.Labels, m.cfg.LeaseTTL, m.cfg.Session)
		if err != nil {
			if abbstore.IsKilled(err) {
				return killedErr(err)
			}
			if abbstore.IsNoneReady(err) {
				// Parked wait: one held events call until a task is ready.
				if werr := m.waitReady(ctx); werr != nil {
					if errors.Is(werr, ErrKilled) {
						return werr
					}
					if ctx.Err() != nil {
						return ctx.Err()
					}
					m.logf("member: idle wait failed (%v) — claiming again", werr)
				}
				backoff = 0
				continue
			}
			// Transport/board trouble: back off, never die on a blip —
			// the lease machinery already tolerates this member going
			// quiet; it must also tolerate the board doing so.
			backoff++
			if backoff > 5 {
				return fmt.Errorf("claim: %w", err)
			}
			pause := time.Duration(1<<backoff) * time.Second
			m.logf("member: claim failed (%v) — retry in %s", err, pause)
			if !sleepCtx(ctx, pause) {
				return ctx.Err()
			}
			continue
		}
		backoff = 0
		processed++
		m.logf("member: claimed %s %q (fence %d, lease %s)", task.ID, task.Title, task.Fence, task.Lease)
		if werr := m.work(ctx, task); werr != nil {
			if errors.Is(werr, ErrKilled) {
				return werr
			}
			if werr != nil && werr != ctx.Err() {
				return werr
			}
			if ctx.Err() != nil {
				return ctx.Err()
			}
		}
	}
}

// work — run one claimed task to done/release/block under a renewing
// lease. Task-local outcomes are settled here; only kills and operator
// shutdown propagate out. The runner runs in its own goroutine so a
// lease death can end the work even when the runner blocks.
func (m *Member) work(ctx context.Context, t *abbstore.ClaimedTask) error {
	wctx, cancel := context.WithCancel(ctx)
	defer cancel()
	dead := make(chan error, 1)
	go m.renewLoop(wctx, t, dead)

	// note doubles as the kill wire: a stripped or stale fence cancels
	// the run, not just the checkpoint.
	note := func(body string) error {
		if err := m.client.Note(t.ID, t.Fence, truncate(body, 32000)); err != nil {
			if abbstore.IsKilled(err) || abbstore.IsFenceLost(err) {
				cancel()
			}
			return err
		}
		return nil
	}

	type runOut struct {
		result string
		err    error
	}
	ru := make(chan runOut, 1)
	go func() {
		r, e := m.cfg.Runner.RunTask(wctx, Task{ID: t.ID, Title: t.Title, Body: t.Body}, note)
		ru <- runOut{r, e}
	}()

	var out runOut
	select {
	case out = <-ru:
	case err := <-dead:
		if abbstore.IsKilled(err) {
			cancel()
			return killedErr(err)
		}
		// Lease lost mid-run: the fence is void, settles cannot land — the
		// task is already back in the pool for a successor.
		cancel()
		select {
		case <-ru: // the runner honored cancellation
		case <-time.After(10 * time.Second):
			m.logf("member: lease on %s lost mid-run and the runner ignored cancellation — abandoning it; a successor re-claims the task", t.ID)
		}
		m.logf("member: lease on %s lost mid-run (%v) — a successor takes it with the checkpoints", t.ID, err)
		return nil
	}

	if out.err != nil {
		if ctx.Err() != nil {
			// Operator stopped the member mid-task: hand it back politely;
			// a hard kill needs no more than the lease lapse.
			_ = m.client.Release(t.ID, t.Fence, "member shutting down")
			return ctx.Err()
		}
		return m.settleFailure(t, out.err)
	}
	return m.settleSuccess(t, out.result)
}

// renewLoop — renew the lease at a steady cadence until the work ends.
// A failed renewal kills the run through the dead channel.
func (m *Member) renewLoop(ctx context.Context, t *abbstore.ClaimedTask, dead chan<- error) {
	every := m.cfg.RenewEvery
	if every <= 0 {
		every = t.Lease / 3
	}
	if every < 250*time.Millisecond {
		every = 250 * time.Millisecond
	}
	tick := time.NewTicker(every)
	defer tick.Stop()
	for {
		select {
		case <-ctx.Done():
			return
		case <-tick.C:
			if err := m.client.Renew(t.ID, t.Fence, 0); err != nil {
				dead <- err
				return
			}
		}
	}
}

// settleFailure — checkpoint the partial work, then hand the task back:
// release to the pool, or block for the lead after repeated failures.
func (m *Member) settleFailure(t *abbstore.ClaimedTask, rerr error) error {
	reason := fmt.Sprintf("member %q failed: %v", m.cfg.Name, rerr)
	if nerr := m.client.Note(t.ID, t.Fence, truncate("checkpoint: "+reason, 32000)); nerr != nil {
		if abbstore.IsKilled(nerr) {
			return killedErr(nerr)
		}
		m.logf("member: checkpoint of failed %s did not land: %v", t.ID, nerr)
	}
	m.fails[t.ID]++
	var err error
	if m.fails[t.ID] >= 3 {
		ask := fmt.Sprintf("%s — failed %d times; needs an owner's answer before it is retried", reason, m.fails[t.ID])
		err = m.client.Block(t.ID, t.Fence, truncate(ask, 2000))
	} else {
		err = m.client.Release(t.ID, t.Fence, truncate(reason, 2000))
	}
	switch {
	case err == nil:
		if m.fails[t.ID] >= 3 {
			m.logf("member: blocked %s after %d failures — waiting for the lead", t.ID, m.fails[t.ID])
		} else {
			m.logf("member: released %s — %s", t.ID, truncate(reason, 200))
		}
	case abbstore.IsKilled(err):
		return killedErr(err)
	case abbstore.IsFenceLost(err):
		m.logf("member: %s lease already lost during settle — the pool owns it", t.ID)
	default:
		m.logf("member: settle of failed %s: %v", t.ID, err)
	}
	return nil
}

// settleSuccess — done, with one transport retry: a blip must not
// silently lose a finished result.
func (m *Member) settleSuccess(t *abbstore.ClaimedTask, result string) error {
	err := m.client.Done(t.ID, t.Fence, truncate(result, 32000))
	if err == nil {
		delete(m.fails, t.ID)
		m.logf("member: done %s — %s", t.ID, truncate(result, 200))
		return nil
	}
	if abbstore.IsKilled(err) {
		return killedErr(err)
	}
	if abbstore.IsFenceLost(err) {
		m.logf("member: lease on %s expired before done — a successor re-runs it", t.ID)
		return nil
	}
	if rerr := m.client.Done(t.ID, t.Fence, truncate(result, 32000)); rerr == nil {
		m.logf("member: done %s landed on retry", t.ID)
		return nil
	} else if abbstore.IsKilled(rerr) {
		return killedErr(rerr)
	}
	m.logf("member: done %s failed twice (%v) — the lease lapse returns it to the pool", t.ID, err)
	return nil
}

// waitReady — one parked events call until a task is ready (or the hold
// lapses); keeps the ack cursor moving.
func (m *Member) waitReady(ctx context.Context) error {
	nack, err := m.client.WaitReady(ctx, m.ack, m.cfg.IdleWait)
	if err != nil {
		if abbstore.IsKilled(err) {
			return killedErr(err)
		}
		return err
	}
	m.ack = nack
	return nil
}

// establish — resolve the board identity: the flag key, else the persisted
// state file, else redeem the invite. The state file holds a live key and
// is written 0600 (filestore's roster/cursor discipline: state next to
// the store; keys never leave the machine that earned them).
func (m *Member) establish() error {
	if m.cfg.Name == "" {
		if h, err := os.Hostname(); err == nil && h != "" {
			m.cfg.Name = h
		} else {
			m.cfg.Name = "member"
		}
	}
	if m.cfg.Runner == nil {
		return errors.New("member: no Runner configured")
	}
	var st memberState
	if m.cfg.StatePath != "" {
		if raw, err := os.ReadFile(m.cfg.StatePath); err == nil {
			_ = json.Unmarshal(raw, &st)
		}
	}
	key := m.cfg.Key
	if key == "" {
		key = st.Key
	}
	if key == "" && m.cfg.Invite == "" {
		return errors.New("member: no board identity — pass --board-key or --board-invite (or a state file from a previous run)")
	}
	m.client = abbstore.NewClient(m.cfg.URL, "")
	if key == "" {
		// First run: join on THIS machine so the key lives here.
		k, actor, board, err := m.client.Join(m.cfg.Invite, m.cfg.Name)
		if err != nil {
			return fmt.Errorf("member: join: %w", err)
		}
		m.client = abbstore.NewClient(m.cfg.URL, k)
		m.setIdentity(actor, board)
		if err := (memberState{URL: m.cfg.URL, Board: board, Name: m.cfg.Name,
			Actor: actor, Key: k}).save(m.cfg.StatePath); err != nil {
			return err
		}
		m.logf("member: joined as %q (actor %s) on board %s — key persisted to %s",
			m.cfg.Name, actor, board, m.cfg.StatePath)
		return nil
	}
	m.client = abbstore.NewClient(m.cfg.URL, key)
	actor, board, err := m.client.WhoAmI()
	if err != nil {
		if m.cfg.Invite != "" && abbstore.IsKilled(err) {
			// The old identity is dead (board rotated / key revoked):
			// redeem a fresh invite rather than guess.
			k, actor, board, jerr := m.client.Join(m.cfg.Invite, m.cfg.Name)
			if jerr != nil {
				return fmt.Errorf("member: old identity dead (%v) and rejoin failed: %w", err, jerr)
			}
			m.client = abbstore.NewClient(m.cfg.URL, k)
			m.setIdentity(actor, board)
			if serr := (memberState{URL: m.cfg.URL, Board: board, Name: m.cfg.Name,
				Actor: actor, Key: k}).save(m.cfg.StatePath); serr != nil {
				return serr
			}
			return nil
		}
		return fmt.Errorf("member: me: %w", err)
	}
	m.setIdentity(actor, board)
	return nil
}

// setIdentity — publish the joined identity (locked: fans read it from
// other goroutines via Actor/BoardID).
func (m *Member) setIdentity(actor, board string) {
	m.mu.Lock()
	defer m.mu.Unlock()
	m.actor, m.board = actor, board
}

// memberState — the persisted identity (survives restarts, exactly like
// the board store's roster/cursor state).
type memberState struct {
	URL, Board, Name, Actor, Key string
}

func (s memberState) save(path string) error {
	if path == "" {
		return nil
	}
	raw, err := json.MarshalIndent(s, "", "  ")
	if err != nil {
		return err
	}
	if err := os.MkdirAll(filepath.Dir(path), 0o700); err != nil {
		return err
	}
	tmp := path + ".tmp"
	if err := os.WriteFile(tmp, raw, 0o600); err != nil {
		return err
	}
	return os.Rename(tmp, path)
}

// --- small helpers -----------------------------------------------------------

func killedErr(err error) error { return fmt.Errorf("%w: %v", ErrKilled, err) }

func truncate(s string, n int) string {
	if len(s) <= n {
		return s
	}
	return s[:n] + "…"
}

func sleepCtx(ctx context.Context, d time.Duration) bool {
	t := time.NewTimer(d)
	defer t.Stop()
	select {
	case <-ctx.Done():
		return false
	case <-t.C:
		return true
	}
}
