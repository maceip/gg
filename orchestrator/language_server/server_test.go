package language_server

import (
	"bytes"
	"context"
	"fmt"
	"net/http"
	"net/http/httptest"
	"strings"
	"sync"
	"testing"

	"github.com/maceip/gg/orchestrator/cortex"
	"github.com/maceip/gg/orchestrator/cortex/config"
	"github.com/maceip/gg/orchestrator/cortex/policyguardian"
	"github.com/maceip/gg/orchestrator/cortex/tools"
	"github.com/maceip/gg/orchestrator/cortex/vetting"
	"github.com/maceip/gg/orchestrator/gateway"
)

// staticModel — one canned reply; the control plane, not the brain, is
// under test here.
type staticModel struct{}

func (staticModel) Complete(context.Context, cortex.ModelRequest) (*cortex.ModelResponse, error) {
	return &cortex.ModelResponse{Text: "FINAL: static"}, nil
}

type allowJudge struct{}

func (allowJudge) CompleteJudgePrompt(context.Context, string) (string, error) {
	return "ALLOW", nil
}

func newTestServer(t *testing.T, csrf string) *httptest.Server {
	t.Helper()
	reg := tools.New(t.TempDir(), true)
	mgr := cortex.NewManager(staticModel{}, policyguardian.New(vetting.New(allowJudge{})),
		reg, config.Default(), nil, t.TempDir())
	gw := gateway.New("http://127.0.0.1:1", "", "m")
	srv := New(mgr, gw, csrf, false)
	ts := httptest.NewServer(srv.Handler())
	t.Cleanup(ts.Close)
	return ts
}

func callMethod(ts *httptest.Server, csrf, method string, payload []byte) *http.Response {
	url := fmt.Sprintf("%s%s%s", ts.URL, servicePath, method)
	req, _ := http.NewRequest(http.MethodPost, url, bytes.NewReader(payload))
	req.Header.Set("Content-Type", "application/json")
	req.Header.Set("x-codeium-csrf-token", csrf)
	resp, err := http.DefaultClient.Do(req)
	if err != nil {
		return nil
	}
	resp.Body.Close()
	return resp
}

// TestServeChaos — the control plane absorbs hostile and malformed input
// and keeps serving: no vector below may kill or wedge the process. (The
// stock 200 MB binary's failure mode was process death; this must not be.)
func TestServeChaos(t *testing.T) {
	const csrf = "chaos-token"
	ts := newTestServer(t, csrf)
	post := func(method string, payload []byte, token string) *http.Response {
		url := fmt.Sprintf("%s%s%s", ts.URL, servicePath, method)
		req, _ := http.NewRequest(http.MethodPost, url, bytes.NewReader(payload))
		req.Header.Set("Content-Type", "application/json")
		req.Header.Set("x-codeium-csrf-token", token)
		resp, err := http.DefaultClient.Do(req)
		if err != nil {
			t.Fatalf("%s: transport died: %v", method, err)
		}
		resp.Body.Close()
		return resp
	}

	if r := post("NewAgentConversation", []byte("this is not json{"), csrf); r.StatusCode != http.StatusBadRequest {
		t.Errorf("garbage JSON = %d, want 400", r.StatusCode)
	}
	if r := post("NoSuchMethod", []byte(`{}`), csrf); r.StatusCode != http.StatusBadRequest {
		t.Errorf("unknown method = %d, want 400", r.StatusCode)
	}
	if r := post("NewAgentConversation", []byte(`{}`), "wrong-token"); r.StatusCode != http.StatusUnauthorized {
		t.Errorf("wrong csrf = %d, want 401", r.StatusCode)
	}
	// Oversized body: the 4 MiB cap turns it away instead of buffering it.
	big := bytes.Repeat([]byte(`{"padding":"`), 1)
	big = append(big, bytes.Repeat([]byte("x"), 5<<20)...)
	big = append(big, []byte(`"}`)...)
	if r := post("NewAgentConversation", big, csrf); r.StatusCode != http.StatusBadRequest {
		t.Errorf("oversized body = %d, want 400", r.StatusCode)
	}
	// GET is refused with the JSON error, not a crash.
	if resp, err := http.Get(ts.URL + servicePath + "GetCapabilities"); err != nil ||
		resp.StatusCode != http.StatusMethodNotAllowed {
		t.Errorf("GET = %v %v, want 405", resp, err)
		resp.Body.Close()
	}
	// A nil JSON body (`null`) decodes to a nil map: methods must cope.
	if r := post("GetAgentTeamMetadata", []byte(`null`), csrf); r.StatusCode != http.StatusOK {
		t.Errorf("null body = %d, want 200 (SwarmStatus on empty state)", r.StatusCode)
	}

	// The plane is still fully alive: a valid conversation + a concurrent
	// flood of health checks and method calls all succeed.
	var wg sync.WaitGroup
	errs := make(chan error, 64)
	for i := 0; i < 16; i++ {
		wg.Add(2)
		go func() { defer wg.Done(); resp, err := http.Get(ts.URL + "/healthz"); if err == nil { resp.Body.Close() }; errs <- err }()
		go func() {
			defer wg.Done()
			resp, err := http.Post(ts.URL+servicePath+"GetCostAccounting", "application/json",
				strings.NewReader(`{}`))
			if err == nil {
				resp.Body.Close()
			}
			errs <- err
		}()
	}
	wg.Wait()
	close(errs)
	for err := range errs {
		if err != nil {
			t.Fatalf("concurrent calls failed: %v", err)
		}
	}

	if r := post("NewAgentConversation", []byte(`{"projectId":"chaos"}`), csrf); r.StatusCode != http.StatusOK {
		t.Errorf("valid call after chaos = %d, want 200", r.StatusCode)
	}
}

// TestServeErrorPathsKeepServing — clean, specific errors for bad input,
// and a working plane afterwards. (Panic containment is two-layered and
// tested where it lives: a panicking model becomes a recorded ERROR step
// in cortex engine_test's TestEngineSurvivesModelPanic; dispatch's recover
// is the outer belt for any method-level panic.)
func TestServeErrorPathsKeepServing(t *testing.T) {
	const csrf = "err-token"
	reg := tools.New(t.TempDir(), true)
	mgr := cortex.NewManager(staticModel{}, policyguardian.New(vetting.New(allowJudge{})),
		reg, config.Default(), nil, t.TempDir())
	gw := gateway.New("http://127.0.0.1:1", "", "m")
	srv := New(mgr, gw, csrf, false)
	ts := httptest.NewServer(srv.Handler())
	defer ts.Close()

	if r := callMethod(ts, csrf, "RevertToCascadeStep", []byte(`{"conversationId":"missing","toIndex":0}`)); r.StatusCode != http.StatusBadRequest {
		t.Errorf("revert on missing trajectory = %d, want 400 (stated error, no crash)", r.StatusCode)
	}
	if r := callMethod(ts, csrf, "BoardPost", []byte(`{}`)); r.StatusCode != http.StatusBadRequest {
		t.Errorf("board post without author = %d, want 400", r.StatusCode)
	}
	if r := callMethod(ts, csrf, "GetCostAccounting", []byte(`{}`)); r.StatusCode != http.StatusOK {
		t.Errorf("after errors, server = %d, want still-200", r.StatusCode)
	}
}
