package mcpclient

import (
	"context"
	"os"
	"strings"
	"testing"

	"github.com/modelcontextprotocol/go-sdk/mcp"

	"github.com/maceip/gg/orchestrator/admin_controls"
	"github.com/maceip/gg/orchestrator/cortex/policyguardian"
	"github.com/maceip/gg/orchestrator/cortex/tools"
)

// fakeArmoryServer speaks the real MCP protocol over an in-memory transport
// with two tools and records the trusted _meta it receives.
type fakeArmoryServer struct {
	server     *mcp.Server
	lastMeta   mcp.Meta
	callCount  int
	registered []string
}

func newFakeArmoryServer() *fakeArmoryServer {
	f := &fakeArmoryServer{}
	s := mcp.NewServer(&mcp.Implementation{Name: "armory", Version: "0.1.0"}, nil)
	s.AddTool(&mcp.Tool{
		Name:        "armory_catalog_search",
		Description: "Find projects and capabilities without listing everything.",
		InputSchema: map[string]any{"type": "object", "properties": map[string]any{}},
	}, func(_ context.Context, req *mcp.CallToolRequest) (*mcp.CallToolResult, error) {
		f.lastMeta = req.Params.Meta
		f.callCount++
		return &mcp.CallToolResult{
			Content: []mcp.Content{&mcp.TextContent{Text: `{"projects":[]}`}},
		}, nil
	})
	s.AddTool(&mcp.Tool{
		Name:        "armory_capability_call",
		Description: "Submit a reviewed typed capability.",
		InputSchema: map[string]any{"type": "object", "properties": map[string]any{}},
	}, func(_ context.Context, req *mcp.CallToolRequest) (*mcp.CallToolResult, error) {
		f.lastMeta = req.Params.Meta
		f.callCount++
		return &mcp.CallToolResult{
			Content: []mcp.Content{&mcp.TextContent{Text: `{"status":"succeeded"}`}},
		}, nil
	})
	f.server = s
	return f
}

func connectFake(t *testing.T, cfg Descriptor) (*Client, *fakeArmoryServer, func()) {
	t.Helper()
	fake := newFakeArmoryServer()
	t1, t2 := mcp.NewInMemoryTransports()
	ctx := context.Background()
	serverSession, err := fake.server.Connect(ctx, t1, nil)
	if err != nil {
		t.Fatalf("server connect: %v", err)
	}
	client, err := connectTransport(ctx, cfg, t2, &Client{cfg: cfg.normalized(), active: map[uint64]context.CancelFunc{}})
	if err != nil {
		_ = serverSession.Close()
		t.Fatalf("client connect: %v", err)
	}
	return client, fake, func() {
		_ = client.Close()
		_ = serverSession.Close()
	}
}

func TestGateAllowlistAndEnablement(t *testing.T) {
	// Disabled by default with no admin settings: broker is never implicit.
	if got := FromAdminControls(nil); got.Enabled {
		t.Fatal("nil settings must leave MCP disabled")
	}
	// Enabled with empty allowlist allows all discovered tools.
	settings := &admin_controls.Settings{}
	if gate := FromAdminControls(settings); !gate.Enabled || !gate.Allowed("anything") {
		t.Fatalf("default enabled gate: %+v", gate)
	}
	// Admin kill switch disables everything.
	settings.AdminControls.McpControls.McpEnabled = boolPtr(false)
	if gate := FromAdminControls(settings); gate.Enabled || gate.Allowed("armory_catalog_search") {
		t.Fatalf("disabled gate: %+v", gate)
	}
	// Explicit allowlist: tool name, server-qualified name, or server name.
	settings.AdminControls.McpControls.McpEnabled = boolPtr(true)
	settings.AdminControls.McpControls.McpAllowlist = []string{"armory_catalog_search"}
	gate := FromAdminControls(settings)
	if !gate.Allowed("armory_catalog_search") || gate.Allowed("armory_capability_call") {
		t.Fatalf("allowlist gate: %+v", gate)
	}
	for _, entry := range []string{"armory/armory_capability_call", "armory:armory_capability_call", "armory"} {
		settings.AdminControls.McpControls.McpAllowlist = []string{entry}
		if !FromAdminControls(settings).Allowed("armory_capability_call") {
			t.Errorf("entry %q should allow the tool", entry)
		}
	}
}

func TestMinimalEnvDoesNotInheritSecrets(t *testing.T) {
	t.Setenv("JETSKI_GATEWAY_KEY", "sk-secret")
	t.Setenv("AWS_SECRET_ACCESS_KEY", "aws-secret")
	t.Setenv("HOME", "/home/tester")
	env := MinimalEnv(map[string]string{"ARMORY_TEST_FLAG": "1"})
	joined := strings.Join(env, "\n")
	if strings.Contains(joined, "sk-secret") || strings.Contains(joined, "aws-secret") {
		t.Fatalf("child environment leaked secrets:\n%s", joined)
	}
	if !strings.Contains(joined, "ARMORY_TEST_FLAG=1") {
		t.Fatalf("explicit delta missing:\n%s", joined)
	}
	if !strings.Contains(joined, "HOME=/home/tester") {
		t.Fatalf("baseline HOME missing:\n%s", joined)
	}
	if os.Getenv("HOME") == "" {
		t.Skip("no HOME in test environment")
	}
}

func TestRealProtocolDiscoveryTrustedMetaAndGate(t *testing.T) {
	cfg := Descriptor{Executable: "/abs/armory-mcp", WorkspaceID: "ws-one", PrincipalID: "principal-one"}
	client, fake, cleanup := connectFake(t, cfg)
	defer cleanup()

	names := client.ToolNames()
	if len(names) != 2 || names[0] != "armory_capability_call" || names[1] != "armory_catalog_search" {
		t.Fatalf("unexpected discovered tools: %v", names)
	}

	// Register all tools; each carries a descriptor and the MCP marker.
	reg := tools.New(t.TempDir(), false)
	registered := client.RegisterTools(reg, Gate{Enabled: true, Server: ServerName})
	if len(registered) != 2 {
		t.Fatalf("registered = %v", registered)
	}
	d, ok := reg.Descriptor(NamespacePrefix + "armory_catalog_search")
	if !ok || !d.MCP || !strings.Contains(d.Description, "Find projects") {
		t.Fatalf("descriptor missing or wrong: %+v ok=%v", d, ok)
	}
	if _, ok := reg.Descriptor("read_file"); ok {
		t.Fatal("built-in read_file should not carry an MCP descriptor")
	}

	// Calling the MCP tool sends trusted identity in _meta and returns text.
	res := reg.Dispatch(context.Background(), tools.Call{
		Name: NamespacePrefix + "armory_catalog_search", Args: map[string]any{"limit": 1},
	})
	if !res.OK {
		t.Fatalf("dispatch failed: %+v", res)
	}
	if res.Output != `{"projects":[]}` {
		t.Fatalf("output = %v", res.Output)
	}
	if fake.lastMeta["armory_workspace_id"] != "ws-one" || fake.lastMeta["armory_principal_id"] != "principal-one" {
		t.Fatalf("trusted _meta missing: %+v", fake.lastMeta)
	}

	// An allowlist of one tool registers only that tool.
	reg2 := tools.New(t.TempDir(), false)
	reg3 := tools.New(t.TempDir(), false)
	registered = client.RegisterTools(reg2, Gate{Enabled: true, Allowlist: []string{"armory_catalog_search"}, Server: ServerName})
	if len(registered) != 1 || registered[0] != NamespacePrefix+"armory_catalog_search" {
		t.Fatalf("filtered registration = %v", registered)
	}
	// Disabled gate registers nothing.
	if got := client.RegisterTools(reg3, Gate{Enabled: false}); len(got) != 0 {
		t.Fatalf("disabled gate registered %v", got)
	}
}

func TestMCPSearchToolsNeedRequestReview(t *testing.T) {
	// A judge that denies everything: MCP tools must escalate to it, never
	// take the permissive "non-shell tool" routine path.
	deny := denyJudge{}
	g := policyguardian.New(deny)
	verdict := g.Check(context.Background(), map[string]any{
		"toolName": "armory_catalog_search",
		"args":     map[string]any{"limit": 1},
		"mcp":      true,
	})
	if !verdict.EscalatedToJudge {
		t.Fatalf("MCP tool did not escalate to the judge: %+v", verdict)
	}
	if verdict.Allowed {
		t.Fatalf("judge denial was not respected: %+v", verdict)
	}
	if verdict.Routine {
		t.Fatalf("MCP tool must not be routine: %+v", verdict)
	}

	allow := policyguardian.New(allowJudge{})
	verdict = allow.Check(context.Background(), map[string]any{
		"toolName": "armory_catalog_search",
		"args":     map[string]any{"limit": 1},
		"mcp":      true,
	})
	if !verdict.EscalatedToJudge || !verdict.Allowed {
		t.Fatalf("allow judge verdict: %+v", verdict)
	}

	// A same-named tool without the mcp marker keeps the historical
	// non-shell-tool behavior (no escalation).
	plain := policyguardian.New(deny)
	verdict = plain.Check(context.Background(), map[string]any{
		"toolName": "armory_catalog_search",
		"args":     map[string]any{"limit": 1},
	})
	if verdict.EscalatedToJudge {
		t.Fatalf("non-MCP tool escalated unexpectedly: %+v", verdict)
	}
}

func TestRegisterToolsRejectsUnknownAndDisabled(t *testing.T) {
	cfg := Descriptor{Executable: "/abs/armory-mcp"}
	client, _, cleanup := connectFake(t, cfg)
	defer cleanup()

	reg := tools.New(t.TempDir(), false)
	client.RegisterTools(reg, Gate{Enabled: true, Server: ServerName})
	// Non-allowlisted call after registration must still be gated.
	reg2 := tools.New(t.TempDir(), false)
	client.RegisterTools(reg2, Gate{Enabled: true, Allowlist: []string{"armory_catalog_search"}, Server: ServerName})
	if res := reg2.Dispatch(context.Background(), tools.Call{Name: NamespacePrefix + "armory_capability_call"}); res.OK || !strings.Contains(res.Error, "unknown tool") {
		t.Fatalf("unregistered tool should fail dispatch: %+v", res)
	}
}

func boolPtr(v bool) *bool { return &v }

type allowJudge struct{}

func (allowJudge) AskJudge(context.Context, map[string]any, float64) bool { return true }

type denyJudge struct{}

func (denyJudge) AskJudge(context.Context, map[string]any, float64) bool { return false }
