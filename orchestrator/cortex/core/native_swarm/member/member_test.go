package member

import (
	"context"
	"encoding/json"
	"errors"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"sync"
	"testing"
	"time"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board/abbstore"
)

// ---------------------------------------------------------------------------
// fakeAbb — the minimum of the board's task/lease contract the member
// loop lives on: join/me/claim/events and the fenced ops. Refusals use
// the stable codes so the classification paths run for real.
// ---------------------------------------------------------------------------

type fakeTask struct{ id, title, body string }

type fakeAbb struct {
	mu        sync.Mutex
	stripped  bool
	killNote  bool // the next note strips the caller (mid-run kill)
	fence     int64
	ready     []fakeTask
	cur       *fakeTask

	joins    []string
	claims   int
	events   int
	renews   int
	notes    []string
	dones    []string
	releases []string
	blocks   []string
	srv      *httptest.Server
}

func newFakeAbb(t *testing.T, tasks ...fakeTask) *fakeAbb {
	t.Helper()
	f := &fakeAbb{ready: append([]fakeTask{}, tasks...)}
	mux := http.NewServeMux()
	post := func(name string, h func(map[string]any) map[string]any) {
		mux.HandleFunc("/"+name, func(w http.ResponseWriter, r *http.Request) {
			var args map[string]any
			_ = json.NewDecoder(r.Body).Decode(&args)
			write(t, w, h(args))
		})
	}
	post("join", func(a map[string]any) map[string]any {
		f.mu.Lock()
		defer f.mu.Unlock()
		f.joins = append(f.joins, argS(a, "name"))
		return ok(map[string]any{"key": "mem-key", "you": "a9", "board": "b1"})
	})
	post("invite", func(a map[string]any) map[string]any {
		return ok(map[string]any{"invite": "inv-9", "give": `join as <your-role>: invite inv-9`})
	})
	post("me", f.auth(func(a map[string]any) map[string]any {
		return ok(map[string]any{"you": map[string]any{"id": "a9"}, "board": map[string]any{"id": "b1"}})
	}))
	post("claim", f.auth(func(a map[string]any) map[string]any {
		f.claims++
		if len(f.ready) == 0 {
			return refuse("none_ready", "no ready task matches; wait for one")
		}
		tk := f.ready[0]
		f.ready = f.ready[1:]
		f.cur = &tk
		f.fence++
		return ok(map[string]any{
			"task":         map[string]any{"id": tk.id, "title": tk.title, "body": tk.body, "state": "claimed"},
			"fence":        f.fence,
			"expires_in_s": 1,
		})
	}))
	post("events", f.auth(func(a map[string]any) map[string]any {
		f.events++
		if w := argI(a, "wait_s"); w > 0 { // a real parked wait, not a poll
			f.mu.Unlock()
			time.Sleep(time.Duration(w) * time.Second)
			f.mu.Lock()
		}
		return ok(map[string]any{"events": []any{}, "last": 7, "head": 7})
	}))
	post("renew", f.fenced(func(a map[string]any) map[string]any {
		f.renews++
		return ok(map[string]any{"id": argS(a, "id"), "expires_in_s": 1})
	}))
	post("note", f.fenced(func(a map[string]any) map[string]any {
		f.notes = append(f.notes, argS(a, "body"))
		if f.killNote {
			f.stripped = true
			return refuse("no_grant", "you were killed and cannot add workers")
		}
		return ok(map[string]any{"id": argS(a, "id")})
	}))
	post("done", f.fenced(func(a map[string]any) map[string]any {
		f.dones = append(f.dones, argS(a, "result"))
		f.cur = nil
		return ok(map[string]any{"id": argS(a, "id"), "state": "done"})
	}))
	post("release", f.fenced(func(a map[string]any) map[string]any {
		f.releases = append(f.releases, argS(a, "reason"))
		if f.cur != nil && argS(a, "reason") != "member shutting down" {
			f.ready = append(f.ready, *f.cur) // release returns it to the pool
		}
		f.cur = nil
		return ok(map[string]any{"id": argS(a, "id")})
	}))
	post("block", f.fenced(func(a map[string]any) map[string]any {
		f.blocks = append(f.blocks, argS(a, "ask"))
		f.cur = nil
		return ok(map[string]any{"id": argS(a, "id")})
	}))
	f.srv = httptest.NewServer(mux)
	t.Cleanup(f.srv.Close)
	return f
}

// auth — a board op the caller's still welcome on.
func (f *fakeAbb) auth(h func(map[string]any) map[string]any) func(map[string]any) map[string]any {
	return func(a map[string]any) map[string]any {
		f.mu.Lock()
		defer f.mu.Unlock()
		if f.stripped {
			return refuse("no_grant", "your grants were stripped")
		}
		return h(a)
	}
}

// fenced — a lease op: dead fences are rejected, never reused.
func (f *fakeAbb) fenced(h func(map[string]any) map[string]any) func(map[string]any) map[string]any {
	return func(a map[string]any) map[string]any {
		f.mu.Lock()
		defer f.mu.Unlock()
		if f.stripped {
			return refuse("no_grant", "your grants were stripped")
		}
		if f.cur == nil || argI(a, "fence") != f.fence {
			return refuse("not_holder", "your lease expired, was revoked or released")
		}
		return h(a)
	}
}

func (f *fakeAbb) push(tk fakeTask) {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.ready = append(f.ready, tk)
}

func (f *fakeAbb) setStripped() {
	f.mu.Lock()
	defer f.mu.Unlock()
	f.stripped = true
}

func write(t *testing.T, w http.ResponseWriter, m map[string]any) {
	w.Header().Set("Content-Type", "application/json")
	_ = json.NewEncoder(w).Encode(m)
}

func ok(fields map[string]any) map[string]any    { fields["ok"] = true; return fields }
func refuse(code, msg string) map[string]any {
	return map[string]any{"ok": false, "err": code, "msg": msg}
}
func argS(m map[string]any, k string) string  { s, _ := m[k].(string); return s }
func argI(m map[string]any, k string) int64   { v, _ := m[k].(float64); return int64(v) }

// cfg — a member against the fake: resumed identity, tight idle waits.
func fcfg(f *fakeAbb, cfg Config) Config {
	cfg.URL = f.srv.URL
	if cfg.Key == "" && cfg.Invite == "" {
		cfg.Key = "mem-key"
	}
	if cfg.IdleWait == 0 {
		cfg.IdleWait = time.Second
	}
	return cfg
}

// ---------------------------------------------------------------------------
// the loop
// ---------------------------------------------------------------------------

// TestClaimRunDone — the happy path: claim → run (one checkpoint) → done.
func TestClaimRunDone(t *testing.T) {
	f := newFakeAbb(t, fakeTask{"t1", "T one", "body one"})
	var got Task
	m := New(fcfg(f, Config{MaxTasks: 1, Runner: FuncRunner(func(ctx context.Context, tk Task, note func(string) error) (string, error) {
		got = tk
		if err := note("half done"); err != nil {
			return "", err
		}
		return "did it", nil
	})}))
	if err := m.Run(context.Background()); err != nil {
		t.Fatalf("Run: %v", err)
	}
	if got.ID != "t1" || got.Title != "T one" || got.Body != "body one" {
		t.Errorf("task seen by runner = %+v", got)
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.dones) != 1 || f.dones[0] != "did it" {
		t.Errorf("dones = %v, want [\"did it\"]", f.dones)
	}
	if len(f.notes) != 1 || f.notes[0] != "half done" {
		t.Errorf("notes = %v, want the mid-run checkpoint", f.notes)
	}
	if f.claims != 1 {
		t.Errorf("claims = %d, want 1", f.claims)
	}
}

// TestRunnerFailureReleases — a failed run checkpoints for the successor
// and hands the task back with the reason.
func TestRunnerFailureReleases(t *testing.T) {
	f := newFakeAbb(t, fakeTask{"t1", "T one", "body"})
	m := New(fcfg(f, Config{MaxTasks: 1, Runner: FuncRunner(func(context.Context, Task, func(string) error) (string, error) {
		return "", errors.New("boom")
	})}))
	if err := m.Run(context.Background()); err != nil {
		t.Fatalf("Run: %v (a task-local failure is not fatal)", err)
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.dones) != 0 {
		t.Errorf("dones = %v, want none", f.dones)
	}
	if len(f.notes) != 1 || !contains(f.notes[0], "boom") {
		t.Errorf("notes = %v, want a checkpoint carrying the failure", f.notes)
	}
	if len(f.releases) != 1 || !contains(f.releases[0], "boom") {
		t.Errorf("releases = %v, want the reason", f.releases)
	}
}

// TestIdleWaitThenClaim — none_ready parks on events exactly the way the
// server's own fix suggests, then the next claim takes the new task.
func TestIdleWaitThenClaim(t *testing.T) {
	f := newFakeAbb(t)
	go func() {
		time.Sleep(150 * time.Millisecond)
		f.push(fakeTask{"t9", "T nine", "b"})
	}()
	m := New(fcfg(f, Config{MaxTasks: 1, Runner: FuncRunner(func(context.Context, Task, func(string) error) (string, error) {
		return "nine done", nil
	})}))
	if err := m.Run(context.Background()); err != nil {
		t.Fatalf("Run: %v", err)
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.claims < 2 {
		t.Errorf("claims = %d, want ≥2 (one parked wait between them)", f.claims)
	}
	if f.events < 1 {
		t.Errorf("events = %d, want ≥1 parked wait", f.events)
	}
	if len(f.dones) != 1 || f.dones[0] != "nine done" {
		t.Errorf("dones = %v", f.dones)
	}
}

// TestKilledWhileIdle — a grant strip (the board's kill) stops the member
// on its next board call; ErrKilled is never retried.
func TestKilledWhileIdle(t *testing.T) {
	f := newFakeAbb(t)
	go func() {
		time.Sleep(200 * time.Millisecond)
		f.setStripped()
	}()
	m := New(fcfg(f, Config{Runner: FuncRunner(func(context.Context, Task, func(string) error) (string, error) {
		return "", errors.New("should not run")
	})}))
	err := m.Run(context.Background())
	if !errors.Is(err, ErrKilled) {
		t.Fatalf("Run err = %v, want ErrKilled", err)
	}
}

// TestKilledMidRunThroughNote — the checkpoint wire doubles as the kill
// wire: a stripped fence cancels the run and exits ErrKilled without a
// pointless release attempt.
func TestKilledMidRunThroughNote(t *testing.T) {
	f := newFakeAbb(t, fakeTask{"t1", "T one", "body"})
	f.mu.Lock()
	f.killNote = true
	f.mu.Unlock()
	m := New(fcfg(f, Config{MaxTasks: 1, Runner: FuncRunner(func(ctx context.Context, tk Task, note func(string) error) (string, error) {
		if err := note("half"); err == nil {
			return "", errors.New("note should have failed: the fence is already dead")
		}
		<-ctx.Done() // the member cancels the run on a dead fence
		return "", ctx.Err()
	})}))
	err := m.Run(context.Background())
	if !errors.Is(err, ErrKilled) {
		t.Fatalf("Run err = %v, want ErrKilled", err)
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.releases) != 0 {
		t.Errorf("releases = %v, want none (a killed member has nothing to settle with)", f.releases)
	}
}

// TestRenewKeepsLease — the renewer beats the lease while the runner works.
func TestRenewKeepsLease(t *testing.T) {
	f := newFakeAbb(t, fakeTask{"t1", "T one", "body"})
	m := New(fcfg(f, Config{
		MaxTasks: 1, RenewEvery: 250 * time.Millisecond,
		Runner: FuncRunner(func(ctx context.Context, tk Task, note func(string) error) (string, error) {
			select { // a run long enough for several renewals
			case <-time.After(700 * time.Millisecond):
				return "slow but done", nil
			case <-ctx.Done():
				return "", ctx.Err()
			}
		}),
	}))
	if err := m.Run(context.Background()); err != nil {
		t.Fatalf("Run: %v", err)
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if f.renews < 2 {
		t.Errorf("renews = %d, want ≥2 during a 700ms run", f.renews)
	}
	if len(f.dones) != 1 || f.dones[0] != "slow but done" {
		t.Errorf("dones = %v", f.dones)
	}
}

// TestShutdownReleases — Ctrl-C mid-task hands the running claim back.
func TestShutdownReleases(t *testing.T) {
	f := newFakeAbb(t, fakeTask{"t1", "T one", "body"})
	started := make(chan struct{})
	m := New(fcfg(f, Config{Runner: FuncRunner(func(ctx context.Context, tk Task, note func(string) error) (string, error) {
		close(started)
		<-ctx.Done()
		return "", ctx.Err()
	})}))
	ctx, cancel := context.WithCancel(context.Background())
	res := make(chan error, 1)
	go func() { res <- m.Run(ctx) }()
	<-started
	cancel()
	select {
	case err := <-res:
		if !errors.Is(err, context.Canceled) {
			t.Fatalf("Run err = %v, want context.Canceled", err)
		}
	case <-time.After(5 * time.Second):
		t.Fatal("Run did not return after shutdown")
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.releases) != 1 || f.releases[0] != "member shutting down" {
		t.Errorf("releases = %v, want [member shutting down]", f.releases)
	}
}

// TestPoisonTaskBlocks — the third failure of the same task asks the lead
// instead of looping forever through this member (release re-queues, block
// does not — the fake models that truthfully).
func TestPoisonTaskBlocks(t *testing.T) {
	f := newFakeAbb(t, fakeTask{"t1", "T one", "body"})
	m := New(fcfg(f, Config{MaxTasks: 3, Runner: FuncRunner(func(context.Context, Task, func(string) error) (string, error) {
		return "", errors.New("always fails")
	})}))
	if err := m.Run(context.Background()); err != nil {
		t.Fatalf("Run: %v", err)
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.blocks) != 1 {
		t.Errorf("blocks = %v, want the poison task to ask the lead once (releases: %v)", f.blocks, f.releases)
	}
	if len(f.releases) != 2 {
		t.Errorf("releases = %v, want two before the block", f.releases)
	}
}

// ---------------------------------------------------------------------------
// identity
// ---------------------------------------------------------------------------

// TestJoinPersistsAndResumes — first run redeems the invite on THIS
// machine and keeps the key (0600); a second member process resumes from
// the state file without joining again.
func TestJoinPersistsAndResumes(t *testing.T) {
	f := newFakeAbb(t, fakeTask{"t1", "T one", "body one"}, fakeTask{"t2", "T two", "body two"})
	state := filepath.Join(t.TempDir(), "member.json")

	m1 := New(fcfg(f, Config{Invite: "inv-1", Name: "worker-a", StatePath: state, MaxTasks: 1,
		Runner: FuncRunner(func(context.Context, Task, func(string) error) (string, error) {
			return "first", nil
		})}))
	if err := m1.Run(context.Background()); err != nil {
		t.Fatalf("first Run: %v", err)
	}
	fi, err := os.Stat(state)
	if err != nil {
		t.Fatalf("state file: %v", err)
	}
	if fi.Mode().Perm() != 0o600 {
		t.Errorf("state file mode = %v, want 0600 (it holds a live board key)", fi.Mode())
	}

	m2 := New(Config{URL: f.srv.URL, Name: "worker-a", StatePath: state, IdleWait: time.Second,
		MaxTasks: 1, Runner: FuncRunner(func(context.Context, Task, func(string) error) (string, error) {
			return "second", nil
		})})
	if err := m2.Run(context.Background()); err != nil {
		t.Fatalf("second Run: %v", err)
	}
	f.mu.Lock()
	defer f.mu.Unlock()
	if len(f.joins) != 1 || f.joins[0] != "worker-a" {
		t.Errorf("joins = %v, want exactly one (the resume must not re-join)", f.joins)
	}
	if len(f.dones) != 2 || f.dones[0] != "first" || f.dones[1] != "second" {
		t.Errorf("dones = %v, want both tasks done", f.dones)
	}
}

// TestClientInviteNamesTheMember — the lead's invite carries the member
// name in the give text (the handoff the operator pastes on the other
// machine).
func TestClientInviteNamesTheMember(t *testing.T) {
	f := newFakeAbb(t)
	c := abbstore.NewClient(f.srv.URL, "mem-key")
	code, give, err := c.InviteMember("worker-2")
	if err != nil {
		t.Fatalf("InviteMember: %v", err)
	}
	if code != "inv-9" {
		t.Errorf("invite = %q", code)
	}
	if !contains(give, "worker-2") {
		t.Errorf("give text %q does not carry the member name", give)
	}
}

func contains(s, sub string) bool { return strings.Contains(s, sub) }
