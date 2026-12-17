package member

import (
	"context"
	"errors"
	"os"
	"path/filepath"
	"sync/atomic"
	"testing"
	"time"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board/abbstore"
	"github.com/maceip/gg/orchestrator/internal/abbtest"
)

// TestMemberLiveScenario — the remote-member seam against a REAL abb:
// join → claim (session published) → done; a lead-side kill (grant strip)
// stops a member; a revoked fence (the lease-death path) hands the task
// back and the same member recovers it and finishes.
func TestMemberLiveScenario(t *testing.T) {
	base := abbtest.URL(t)
	ctx, cancel := context.WithTimeout(context.Background(), 60*time.Second)
	defer cancel()

	// The lead: open the board, then its admin task surface.
	c0 := abbstore.NewClient(base, "")
	rep, err := c0.Call("open", map[string]any{"name": "lead"})
	if err != nil {
		t.Fatalf("open: %v", err)
	}
	lead := abbstore.NewClient(base, rep["key"].(string))

	// 1. The happy path: a task posted by the lead, claimed by a joined
	//    member, finished with a result.
	t1, err := lead.MakeTask("T one", "body one", nil)
	if err != nil {
		t.Fatalf("MakeTask: %v", err)
	}
	code, give, err := lead.InviteMember("member-1")
	if err != nil {
		t.Fatalf("InviteMember: %v", err)
	}
	if !contains(give, "member-1") {
		t.Errorf("give text %q does not name the member", give)
	}
	finish1 := make(chan struct{})
	state1 := filepath.Join(t.TempDir(), "member.json")
	m1 := New(Config{URL: base, Invite: code, Name: "member-1", StatePath: state1,
		Session: "https://ctrl.member-1.example:5387", IdleWait: 2 * time.Second, MaxTasks: 1, Logf: t.Logf,
		Runner: FuncRunner(func(rctx context.Context, tk Task, note func(string) error) (string, error) {
			select {
			case <-finish1:
				if err := note("almost done"); err != nil {
					return "", err
				}
				return "did " + tk.Title, nil
			case <-rctx.Done():
				return "", rctx.Err()
			}
		})})
	res1 := make(chan error, 1)
	go func() { res1 <- m1.Run(ctx) }()
	poll(t, 15*time.Second, "member-1 to claim t1", func() bool {
		s, _, err := lead.TaskState(t1)
		return err == nil && s == "claimed"
	})
	// The session pointer travels with the claim (the recovered
	// RemoteControlLocation echo).
	if srep, err := lead.Call("show", map[string]any{"id": t1}); err == nil {
		if task, ok := srep["task"].(map[string]any); ok {
			if got, _ := task["session"].(string); got != "https://ctrl.member-1.example:5387" {
				t.Errorf("claim session = %q, want the member's control-plane pointer", got)
			}
		}
	}
	close(finish1)
	poll(t, 15*time.Second, "t1 to finish", func() bool {
		s, r, err := lead.TaskState(t1)
		return err == nil && s == "done" && contains(r, "did T one")
	})
	if err := <-res1; err != nil {
		t.Errorf("member-1 Run: %v", err)
	}
	if !exists0600(t, state1) {
		t.Errorf("member state file %s missing or not 0600", state1)
	}

	// 2. A lead-side kill: stripping the member's grants stops it on its
	//    next board call ("you were killed and cannot add workers" —
	//    server-enforced here).
	code2, _, err := lead.InviteMember("member-2")
	if err != nil {
		t.Fatalf("InviteMember 2: %v", err)
	}
	m2 := New(Config{URL: base, Invite: code2, Name: "member-2",
		StatePath: filepath.Join(t.TempDir(), "member.json"),
		IdleWait: time.Second, Logf: t.Logf,
		Runner: FuncRunner(func(context.Context, Task, func(string) error) (string, error) {
			return "", errors.New("member-2 should never run a task")
		})})
	res2 := make(chan error, 1)
	go func() { res2 <- m2.Run(ctx) }()
	poll(t, 15*time.Second, "member-2 to join (idle)", func() bool { return m2.Actor() != "" })
	if _, err := lead.Call("grant", map[string]any{"actor": m2.Actor(), "can": []string{}}); err != nil {
		t.Fatalf("grant strip: %v", err)
	}
	select {
	case err := <-res2:
		if !errors.Is(err, ErrKilled) {
			t.Errorf("killed member exit = %v, want ErrKilled", err)
		}
	case <-time.After(15 * time.Second):
		t.Fatal("killed member did not exit")
	}

	// 3. Fence death (the revoke path): the member's fence goes void
	//    mid-run, the task returns to the pool, and the member re-claims
	//    it and finishes — the same fence discipline a lapsed lease or a
	//    kill -9 exercises.
	t3, err := lead.MakeTask("T three", "body three", nil)
	if err != nil {
		t.Fatalf("MakeTask 3: %v", err)
	}
	code3, _, err := lead.InviteMember("member-3")
	if err != nil {
		t.Fatalf("InviteMember 3: %v", err)
	}
	var attempts int32
	m3 := New(Config{URL: base, Invite: code3, Name: "member-3",
		StatePath: filepath.Join(t.TempDir(), "member.json"),
		RenewEvery: 300 * time.Millisecond, IdleWait: time.Second, MaxTasks: 2, Logf: t.Logf,
		Runner: FuncRunner(func(rctx context.Context, tk Task, note func(string) error) (string, error) {
			if atomic.AddInt32(&attempts, 1) == 1 {
				<-rctx.Done() // first claim dies with its fence
				return "", rctx.Err()
			}
			return "recovered " + tk.ID, nil
		})})
	res3 := make(chan error, 1)
	go func() { res3 <- m3.Run(ctx) }()
	poll(t, 15*time.Second, "member-3 to claim t3", func() bool {
		s, _, err := lead.TaskState(t3)
		return err == nil && s == "claimed"
	})
	if _, err := lead.Call("revoke", map[string]any{"id": t3, "reason": "fence-death drill"}); err != nil {
		t.Fatalf("revoke: %v", err)
	}
	poll(t, 15*time.Second, "t3 to finish after the fence death", func() bool {
		s, r, err := lead.TaskState(t3)
		return err == nil && s == "done" && contains(r, "recovered")
	})
	if err := <-res3; err != nil {
		t.Errorf("member-3 Run: %v", err)
	}
}

// poll — tiny conditional wait used by the live scenario.
func poll(t *testing.T, timeout time.Duration, what string, cond func() bool) {
	t.Helper()
	deadline := time.Now().Add(timeout)
	for time.Now().Before(deadline) {
		if cond() {
			return
		}
		time.Sleep(100 * time.Millisecond)
	}
	t.Fatalf("timed out waiting for %s", what)
}

// exists0600 — the member identity file holds a live key.
func exists0600(t *testing.T, path string) bool {
	t.Helper()
	fi, err := os.Stat(path)
	return err == nil && fi.Mode().Perm() == 0o600
}
