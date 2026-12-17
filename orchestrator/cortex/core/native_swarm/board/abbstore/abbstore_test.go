package abbstore

import (
	"fmt"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"github.com/maceip/gg/orchestrator/internal/abbtest"

	"github.com/maceip/gg/orchestrator/cortex/core/native_swarm/board"
)

// ---------------------------------------------------------------------------
// offline units
// ---------------------------------------------------------------------------

func TestParseID(t *testing.T) {
	for in, want := range map[string]int64{"m12": 12, "a3": 3, "b9x": 0, "m0": 0, "": 0, "zz": 0} {
		if got := parseID(in); got != want {
			t.Errorf("parseID(%q) = %d, want %d", in, got, want)
		}
	}
}

// TestSlug — abb's channel rule: "1-40 chars of a-z 0-9 _ . : - starting
// with a letter or digit".
func TestSlug(t *testing.T) {
	for in, want := range map[string]string{
		"sub-001":  "sub-001",
		"A B":      "a-b",
		"--x":      "x",
		".lead":    "lead",
		"":         "member",
		"UPPER":    "upper",
		"café":     "caf",
		"caf-":     "caf",
		strings.Repeat("a", 50): strings.Repeat("a", 40),
	} {
		if got := slug(in); got != want {
			t.Errorf("slug(%q) = %q, want %q", in, got, want)
		}
	}
}

// TestDecodeKind — inverse of the "[kind] text" post encoding; foreign
// bodies come back as fyi with the body intact.
func TestDecodeKind(t *testing.T) {
	for _, k := range []board.MessageKind{board.KindDecision, board.KindFailure,
		board.KindReview, board.KindStuck, board.KindQuota, board.KindError, board.KindFyi} {
		kind, text := decodeKind(fmt.Sprintf("[%s] hello", k))
		if kind != k || text != "hello" {
			t.Errorf("decodeKind(%q) = (%q,%q)", k, kind, text)
		}
	}
	if k, text := decodeKind("plain note"); k != board.KindFyi || text != "plain note" {
		t.Errorf("foreign body: (%q,%q)", k, text)
	}
	if k, text := decodeKind("[not-a-kind] x"); k != board.KindFyi || text != "[not-a-kind] x" {
		t.Errorf("unknown tag: (%q,%q)", k, text)
	}
}

// TestCallErrorEnvelope — the client surfaces abb's ok:false replies as
// *OpError with the stable code (contract: "err (stable code), msg, fix").
func TestCallErrorEnvelope(t *testing.T) {
	srv := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		fmt.Fprint(w, `{"ok":false,"err":"no_grant","msg":"your key is scoped to channels sub-001,main","fix":{"op":"read","args":{"ch":"sub-001"}}}`)
	}))
	defer srv.Close()
	s := &Store{url: srv.URL, hc: srv.Client(), members: map[string]*member{}, limiter: board.NewRateLimiter(60)}
	_, err := s.call("k", "post", map[string]any{})
	oe, ok := err.(*OpError)
	if !ok {
		t.Fatalf("call error type = %T (%v), want *OpError", err, err)
	}
	if oe.Code != "no_grant" || oe.Op != "post" || !strings.Contains(oe.Msg, "scoped") {
		t.Errorf("OpError = %+v", oe)
	}
	if oe.Fix["op"] != "read" {
		t.Errorf("Fix = %v, want the server's fix call", oe.Fix)
	}
}

// TestStateRoundtrip — the state file carries board identity, members,
// keys and read cursors across restarts (the filestore cursor-file analog).
func TestStateRoundtrip(t *testing.T) {
	path := filepath.Join(t.TempDir(), "state.json")
	s := &Store{url: "https://example", board: "bX", title: "t", admKey: "abb_k",
		openActor: "a1", coordinator: "coordinator", statePath: path,
		members: map[string]*member{}, limiter: board.NewRateLimiter(60), hc: &http.Client{}}
	s.members["sub-001"] = &member{Name: "sub-001", Role: "worker", HomeCh: "sub-001",
		Channels: []string{"main", "sub-001"}, Key: "abb_m", Actor: "a2",
		Heads: map[string]int64{"sub-001": 12}}
	if err := s.persist(); err != nil {
		t.Fatal(err)
	}
	st, err := loadState(path)
	if err != nil {
		t.Fatal(err)
	}
	if st.Board != "bX" || st.Key != "abb_k" || st.Coordinator != "coordinator" {
		t.Errorf("identity lost: %+v", st)
	}
	if len(st.Members) != 1 || st.Members[0].Name != "sub-001" || st.Members[0].Key != "abb_m" {
		t.Fatalf("members lost: %+v", st.Members)
	}
	if st.Members[0].Heads["sub-001"] != 12 {
		t.Errorf("cursor lost: %+v", st.Members[0].Heads)
	}
	fi, err := os.Stat(path)
	if err != nil {
		t.Fatal(err)
	}
	if fi.Mode().Perm() != 0o600 {
		t.Errorf("state file mode = %v, want 0600 (it holds live board keys)", fi.Mode())
	}
}

// ---------------------------------------------------------------------------
// live contract — runs only when an abb server is reachable: ABB_TEST_URL
// (e.g. a local `abb -addr 127.0.0.1:8787`), or the real binary built from
// ~/abb (default), which the test boots on a free port with a throwaway db.
// No keys are written outside the test's temp dirs.
// ---------------------------------------------------------------------------

// testURL — a live abb: ABB_TEST_URL (e.g. a local `abb -addr
// 127.0.0.1:8787`), or the real binary booted on a free port with a
// throwaway db (search order and skip rules live in internal/abbtest).
func testURL(t *testing.T) string {
	t.Helper()
	return abbtest.URL(t)
}

// TestStoreLiveScenario — a whole swarm on a real abb: open → hosted joins
// → posts → cursored reads → unread peek → kill → counts → restart.
func TestStoreLiveScenario(t *testing.T) {
	base := testURL(t)
	dir := t.TempDir()
	st, err := Open(board.BackendOptions{URL: base, StatePath: filepath.Join(dir, "state.json")})
	if err != nil {
		t.Fatalf("Open: %v", err)
	}
	var s *Store = st.(*Store)

	if s.Coordinator() != "coordinator" {
		t.Fatalf("Coordinator() = %q, want the pre-seeded opener", s.Coordinator())
	}
	if !strings.HasPrefix(s.Swarm(), "b") {
		t.Errorf("Swarm() = %q, want an abb board id", s.Swarm())
	}
	for _, w := range []board.Member{
		{Name: "sub-001", Role: "codebase researcher"},
		{Name: "sub-002", Role: "test writer"},
	} {
		if err := s.AddMember(w); err != nil {
			t.Fatalf("AddMember(%s): %v", w.Name, err)
		}
	}
	if got := s.Roster(); strings.Join(got, ",") != "coordinator,sub-001,sub-002" {
		t.Fatalf("Roster() = %v", got)
	}
	if err := s.AddMember(board.Member{Name: "sub-001"}); err == nil ||
		!strings.Contains(err.Error(), "duplicate") {
		t.Errorf("duplicate add error = %v", err)
	}

	// coordinator → worker's home channel; worker → main.
	if _, err := s.Post("coordinator", board.KindDecision, "partition the tree", "sub-001"); err != nil {
		t.Fatalf("post decision: %v", err)
	}
	if _, err := s.Post("sub-001", board.KindFyi, "found the seam", "main"); err != nil {
		t.Fatalf("post fyi: %v", err)
	}

	msgs, err := s.Read("sub-001")
	if err != nil {
		t.Fatalf("read sub-001: %v", err)
	}
	if len(msgs) != 1 || msgs[0].Author != "coordinator" || msgs[0].Kind != board.KindDecision ||
		msgs[0].Text != "partition the tree" || msgs[0].Channel != "sub-001" {
		t.Fatalf("read sub-001 = %+v", msgs)
	}
	if again, _ := s.Read("sub-001"); len(again) != 0 {
		t.Fatalf("cursor did not advance: %+v", again)
	}

	// A worker cannot post on a third member's home channel: abb's channel
	// scoping refuses it (the channelFlags discipline of the real board).
	_, err = s.Post("sub-001", board.KindFyi, "intrude", "sub-002")
	if oe, ok := err.(*OpError); !ok || oe.Code != "no_grant" {
		t.Errorf("cross-home post error = %v, want abb no_grant", err)
	}

	// Unread is a peek: it does not consume.
	if _, err := s.Post("coordinator", board.KindReview, "status?", "sub-001"); err != nil {
		t.Fatalf("post review: %v", err)
	}
	if n := s.UnreadCount("sub-001"); n != 1 {
		t.Fatalf("UnreadCount = %d, want 1", n)
	}
	if n := s.UnreadCount("sub-001"); n != 1 {
		t.Fatalf("UnreadCount peek consumed: %d", n)
	}
	if msgs, _ = s.Read("sub-001"); len(msgs) != 1 || msgs[0].Kind != board.KindReview {
		t.Fatalf("read after peek = %+v", msgs)
	}

	// Kill: terminal mark, the actor's grants stripped server-side.
	if err := s.MarkKilled("sub-001"); err != nil {
		t.Fatalf("MarkKilled: %v", err)
	}
	if _, err := s.Post("sub-001", board.KindFyi, "zombie", "main"); err == nil ||
		!strings.Contains(err.Error(), "you were killed and cannot add workers") {
		t.Errorf("killed post error = %v", err)
	}
	if err := s.MarkKilled("coordinator"); err == nil ||
		!strings.Contains(err.Error(), "refusing to kill") {
		t.Errorf("coordinator kill error = %v, want the last_admin refusal", err)
	}
	if err := s.MarkKilled("ghost"); err == nil ||
		!strings.Contains(err.Error(), "not found in conversation directory") {
		t.Errorf("unknown kill error = %v", err)
	}

	// Counts come from the board itself, not the mirror.
	if n := s.MessageCount(); n != 3 {
		t.Fatalf("MessageCount = %d, want 3", n)
	}
	if all := s.Messages(); len(all) != 3 {
		t.Fatalf("Messages() = %d messages, want 3", len(all))
	}

	// Restart: the state file restores identity, members and cursors; the
	// same board is adopted instead of a new one being opened.
	re, err := Open(board.BackendOptions{URL: base, StatePath: filepath.Join(dir, "state.json")})
	if err != nil {
		t.Fatalf("reopen: %v", err)
	}
	rs := re.(*Store)
	if rs.Swarm() != s.Swarm() {
		t.Fatalf("restart opened a different board: %q vs %q", rs.Swarm(), s.Swarm())
	}
	if strings.Join(rs.Roster(), ",") != "coordinator,sub-001,sub-002" {
		t.Fatalf("restart roster = %v", rs.Roster())
	}
	if msgs, _ := rs.Read("sub-001"); len(msgs) != 0 {
		t.Fatalf("restart lost the cursor: %+v", msgs)
	}
	if _, err := rs.Post("sub-002", board.KindFyi, "tests written", "main"); err != nil {
		t.Fatalf("post after restart: %v", err)
	}
	if n := rs.MessageCount(); n != 4 {
		t.Fatalf("MessageCount after restart = %d, want 4", n)
	}
}

// TestMeRejectsBadKey — adopting a bogus key fails loudly instead of
// silently opening a new board.
func TestMeRejectsBadKey(t *testing.T) {
	base := testURL(t)
	_, err := Open(board.BackendOptions{URL: base, Key: "abb_not-a-real-key"})
	if err == nil || !strings.Contains(err.Error(), "abb me:") {
		t.Fatalf("bad adopt error = %v, want an abb me: failure", err)
	}
}
