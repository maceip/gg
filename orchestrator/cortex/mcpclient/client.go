// Package mcpclient connects jet-ski to an Armory MCP broker over stdio using
// the official Go MCP SDK. It owns one long-lived broker per process (never
// one per agent), snapshots the tool schema once at connect, and registers
// allowlisted tools into the cortex tool registry with descriptors.
//
// Contract notes (docs/JETSKI-INTEGRATION.md):
//   - the executable path is absolute and launched directly (no shell/PATH);
//   - the child receives a minimal environment plus an explicit delta, never
//     inherited gateway/board/cloud credentials;
//   - trusted identity travels in MCP _meta (armory_workspace_id,
//     armory_principal_id), never as model-supplied arguments;
//   - tools are registered only when admin controls allow them, and the
//     PolicyGuardian treats them as request-review (see tools.Descriptor.MCP).
package mcpclient

import (
	"context"
	"errors"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"sort"
	"strings"

	"time"

	"github.com/modelcontextprotocol/go-sdk/mcp"

	"github.com/maceip/gg/orchestrator/admin_controls"
	"github.com/maceip/gg/orchestrator/cortex/tools"
)

// Descriptor describes how to launch the Armory stdio broker.
type Descriptor struct {
	// Executable is the absolute path to armory-mcp / armory-mcp.exe.
	Executable string
	// Args are argv entries after the executable (same-executable worker
	// flags are internal to armory and not passed here).
	Args []string
	// WorkspaceID and PrincipalID are sent as trusted _meta on every call.
	WorkspaceID string
	PrincipalID string
	// Cwd confines the child process; defaults to the parent's working dir.
	Cwd string
	// Env is an explicit environment delta for the child (never inherits the
	// parent's full environment).
	Env map[string]string
	// TerminateDuration is how long Close waits for graceful exit after
	// closing stdin before SIGTERM. Zero uses the SDK default.
	TerminateDuration time.Duration
}

// ServerName is the MCP server id used for allowlist matching and error text.
const ServerName = "armory"

// Client is one connected Armory broker session.
type Client struct {
	cfg     Descriptor
	session *mcp.ClientSession
	names   map[string]*mcp.Tool
}

// MinimalEnv returns the small environment the child needs plus the explicit
// delta. It deliberately does not copy the parent environment.
func MinimalEnv(delta map[string]string) []string {
	allowed := []string{
		"PATH", "HOME", "USERPROFILE", "TMPDIR", "TEMP", "TMP",
		"SYSTEMROOT", "WINDIR", "LANG", "LC_ALL",
	}
	seen := map[string]bool{}
	out := make([]string, 0, len(allowed)+len(delta))
	for _, key := range allowed {
		if value, ok := os.LookupEnv(key); ok {
			out = append(out, key+"="+value)
			seen[key] = true
		}
	}
	keys := make([]string, 0, len(delta))
	for key := range delta {
		keys = append(keys, key)
	}
	sort.Strings(keys)
	for _, key := range keys {
		if seen[key] {
			for i, entry := range out {
				if strings.HasPrefix(entry, key+"=") {
					out[i] = key + "=" + delta[key]
				}
			}
			continue
		}
		out = append(out, key+"="+delta[key])
	}
	return out
}

// Connect launches the broker and performs the MCP initialize handshake. The
// tool schema is snapshotted here once and never re-polled.
func Connect(ctx context.Context, cfg Descriptor) (*Client, error) {
	if cfg.Executable == "" {
		return nil, errors.New("mcpclient: executable path is required")
	}
	if !filepath.IsAbs(cfg.Executable) {
		return nil, fmt.Errorf("mcpclient: executable path must be absolute: %q", cfg.Executable)
	}
	if info, err := os.Stat(cfg.Executable); err != nil || info.IsDir() {
		return nil, fmt.Errorf("mcpclient: executable not readable: %s", cfg.Executable)
	}
	cmd := exec.Command(cfg.Executable, cfg.Args...)
	cmd.Env = MinimalEnv(cfg.Env)
	if cfg.Cwd != "" {
		cmd.Dir = cfg.Cwd
	}
	transport := &mcp.CommandTransport{Command: cmd, TerminateDuration: cfg.TerminateDuration}
	return connectTransport(ctx, cfg, transport)
}

// connectTransport is the transport-injected core of Connect, used by tests
// with the SDK's in-memory transport and by production with CommandTransport.
func connectTransport(ctx context.Context, cfg Descriptor, transport mcp.Transport) (*Client, error) {
	client := mcp.NewClient(&mcp.Implementation{Name: "jetski", Version: "1.0"}, nil)
	session, err := client.Connect(ctx, transport, nil)
	if err != nil {
		return nil, fmt.Errorf("mcpclient: connect: %w", err)
	}
	result, err := session.ListTools(ctx, nil)
	if err != nil {
		_ = session.Close()
		return nil, fmt.Errorf("mcpclient: tools/list: %w", err)
	}
	c := &Client{cfg: cfg, session: session, names: map[string]*mcp.Tool{}}
	for _, tool := range result.Tools {
		if tool != nil && tool.Name != "" {
			c.names[tool.Name] = tool
		}
	}
	return c, nil
}

// ToolNames returns the snapshotted tool names in deterministic order.
func (c *Client) ToolNames() []string {
	names := make([]string, 0, len(c.names))
	for name := range c.names {
		names = append(names, name)
	}
	sort.Strings(names)
	return names
}

// Close closes stdin and waits for the broker to exit (SDK terminates after
// its grace period).
func (c *Client) Close() error {
	if c == nil || c.session == nil {
		return nil
	}
	return c.session.Close()
}

// Call invokes one discovered tool with trusted identity metadata. The model
// never supplies workspace/principal.
func (c *Client) Call(ctx context.Context, name string, args map[string]any) (string, error) {
	if _, ok := c.names[name]; !ok {
		return "", fmt.Errorf("mcpclient: unknown tool %q", name)
	}
	if args == nil {
		args = map[string]any{}
	}
	params := &mcp.CallToolParams{Name: name, Arguments: args}
	meta := mcp.Meta{}
	if c.cfg.WorkspaceID != "" {
		meta["armory_workspace_id"] = c.cfg.WorkspaceID
	}
	if c.cfg.PrincipalID != "" {
		meta["armory_principal_id"] = c.cfg.PrincipalID
	}
	if len(meta) > 0 {
		params.Meta = meta
	}
	result, err := c.session.CallTool(ctx, params)
	if err != nil {
		return "", err
	}
	var texts []string
	for _, content := range result.Content {
		if text, ok := content.(*mcp.TextContent); ok {
			texts = append(texts, text.Text)
		}
	}
	out := strings.Join(texts, "\n")
	if result.IsError {
		if out == "" {
			out = "tool returned an error"
		}
		return out, fmt.Errorf("mcpclient: %s", out)
	}
	return out, nil
}

// Gate decides which discovered MCP tools may be registered and invoked.
type Gate struct {
	Enabled   bool
	Allowlist []string
	Server    string
}

// FromAdminControls builds the gate from jet-ski admin settings. When settings
// are nil, MCP is disabled: a broker is never started implicitly.
func FromAdminControls(settings *admin_controls.Settings) Gate {
	if settings == nil {
		return Gate{Enabled: false, Server: ServerName}
	}
	return Gate{
		Enabled:   settings.McpEnabled(),
		Allowlist: append([]string(nil), settings.AdminControls.McpControls.McpAllowlist...),
		Server:    ServerName,
	}
}

// Allowed reports whether a discovered tool passes the admin gate:
// enabled AND (allowlist empty OR the entry names the tool or its server).
func (g Gate) Allowed(tool string) bool {
	if !g.Enabled {
		return false
	}
	if len(g.Allowlist) == 0 {
		return true
	}
	server := g.Server
	if server == "" {
		server = ServerName
	}
	for _, entry := range g.Allowlist {
		entry = strings.TrimSpace(entry)
		if entry == "" {
			continue
		}
		if entry == tool || entry == server || entry == server+"/"+tool || entry == server+":"+tool {
			return true
		}
	}
	return false
}

// RegisterTools snapshots the discovered tools into the registry. Tools not
// allowed by the gate are omitted entirely; every registered tool carries a
// descriptor and is marked MCP so PolicyGuardian requires review.
func (c *Client) RegisterTools(reg *tools.Registry, gate Gate) []string {
	if reg == nil {
		return nil
	}
	registered := []string{}
	for _, name := range c.ToolNames() {
		if !gate.Allowed(name) {
			continue
		}
		tool := c.names[name]
		toolName := name
		reg.RegisterDescriptor(tools.Descriptor{
			Name:        toolName,
			Description: tool.Description,
			InputSchema: tool.InputSchema,
			MCP:         true,
		}, func(ctx context.Context, _ *tools.Registry, call tools.Call) tools.Result {
			if !gate.Allowed(toolName) {
				return tools.Result{OK: false, Error: "MCP tool not allowlisted: " + toolName}
			}
			out, err := c.Call(ctx, toolName, call.Args)
			if err != nil {
				return tools.Result{OK: false, Error: err.Error()}
			}
			return tools.Result{OK: true, Output: out}
		})
		registered = append(registered, toolName)
	}
	return registered
}
