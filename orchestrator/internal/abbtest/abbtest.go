// Package abbtest boots a real abb server for live contract tests: the
// owner's board source (~/Downloads/gg-research/ABB first, then ~/abb), or any
// server named by ABB_TEST_URL. Throwaway db, free port, killed on
// cleanup; no keys are written outside the test's temp dirs.
package abbtest

import (
	"fmt"
	"net"
	"net/http"
	"os"
	"os/exec"
	"path/filepath"
	"testing"
	"time"
)

// URL — a live abb base URL, skipping the test when none is reachable.
// ABB_TEST_URL wins (e.g. the production board, or `abb -addr
// 127.0.0.1:8787`); ABB_BIN names a server binary; otherwise the owner's
// copies are searched.
func URL(t *testing.T) string {
	t.Helper()
	if u := trimsRight(os.Getenv("ABB_TEST_URL")); u != "" {
		return u
	}
	cands := []string{}
	if bin := os.Getenv("ABB_BIN"); bin != "" {
		cands = append(cands, bin)
	}
	// Sibling checkout first: orchestrator/ beside ABB/, then legacy two-level fallback.
	if root := moduleRoot(); root != "" {
		cands = append(cands,
			filepath.Join(root, "..", "abb", "abb"),
			filepath.Join(root, "..", "ABB", "abb"),
			filepath.Join(root, "..", "..", "abb", "abb"),
			filepath.Join(root, "..", "..", "ABB", "abb"))
	}
	if home, err := os.UserHomeDir(); err == nil {
		cands = append(cands, filepath.Join(home, "Downloads", "gg-research", "ABB", "abb"),
			filepath.Join(home, "abb", "abb"))
	}
	for _, bin := range cands {
		if _, err := os.Stat(bin); err == nil {
			return boot(t, bin)
		}
	}
	t.Skip("no abb server available: set ABB_TEST_URL or ABB_BIN, or place the abb binary next to this repo")
	return ""
}

// boot — one throwaway abb on a free port.
func boot(t *testing.T, bin string) string {
	t.Helper()
	l, err := net.Listen("tcp", "127.0.0.1:0")
	if err != nil {
		t.Skipf("no free port: %v", err)
	}
	port := l.Addr().(*net.TCPAddr).Port
	l.Close()
	cmd := exec.Command(bin, "-addr", fmt.Sprintf("127.0.0.1:%d", port),
		"-db", filepath.Join(t.TempDir(), "abb.db"))
	if err := cmd.Start(); err != nil {
		t.Skipf("cannot start %s: %v", bin, err)
	}
	t.Cleanup(func() {
		_ = cmd.Process.Kill()
		_, _ = cmd.Process.Wait()
	})
	base := fmt.Sprintf("http://127.0.0.1:%d", port)
	for i := 0; i < 100; i++ {
		resp, err := http.Get(base + "/health")
		if err == nil {
			resp.Body.Close()
			if resp.StatusCode == http.StatusOK {
				return base
			}
		}
		time.Sleep(100 * time.Millisecond)
	}
	t.Fatalf("abb did not come up on %s", base)
	return ""
}

// moduleRoot — walk up from the working directory to the module (go.mod).
func moduleRoot() string {
	dir, err := os.Getwd()
	if err != nil {
		return ""
	}
	for {
		if _, err := os.Stat(filepath.Join(dir, "go.mod")); err == nil {
			return dir
		}
		parent := filepath.Dir(dir)
		if parent == dir {
			return ""
		}
		dir = parent
	}
}

func trimsRight(s string) string {
	for len(s) > 0 && s[len(s)-1] == '/' {
		s = s[:len(s)-1]
	}
	return s
}
