// Package mcpclient connects jet-ski / GG to an Armory MCP broker over stdio
// using the official Go MCP SDK. It owns one long-lived broker per supervised
// process (never one per agent), snapshots the tool schema once at connect,
// enforces descriptor limits, and owns the child's process tree.
package mcpclient

import (
	"context"
	"encoding/json"
	"errors"
	"fmt"
	"io"
	"os"
	"os/exec"
	"sort"
	"strings"
	"sync"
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
	// TerminateDuration is kept for source compatibility; ShutdownGrace is
	// the authoritative shutdown wait when set.
	TerminateDuration time.Duration

	// Descriptor v1 fields.
	SHA256            string
	RequireDigest     bool
	ContractVersion   int
	BinaryVersion     string
	CorpusVersion     string
	MaxMessageBytes   int
	MaxResultBytes    int
	MaxStderrBytes    int
	InitializeTimeout time.Duration
	CallTimeout       time.Duration
	CancelGrace       time.Duration
	ShutdownGrace     time.Duration
	IdleTimeout       time.Duration
}

// ServerName is the MCP server id used for allowlist matching and error text.
const ServerName = "armory"

// NamespacePrefix is the stable prefix used for registered GG tool names.
const NamespacePrefix = "armory__"

// Client is one connected Armory broker session plus its supervised child.
type Client struct {
	cfg     Descriptor
	session *mcp.ClientSession
	names   map[string]*mcp.Tool

	cmd       *exec.Cmd
	jobClose  func() error
	stderr    *boundedTail
	exited    chan struct{}
	exitErr   error
	exitMu    sync.Mutex
	closeOnce sync.Once
	closeErr  error

	mu     sync.Mutex
	closed bool
	nextID uint64
	active map[uint64]context.CancelFunc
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

// Connect validates the descriptor, launches the broker directly by argv, and
// performs the MCP initialize handshake within the descriptor's deadline.
func Connect(ctx context.Context, cfg Descriptor) (*Client, error) {
	cfg = cfg.normalized()
	if err := cfg.Validate(); err != nil {
		return nil, err
	}
	if info, err := os.Stat(cfg.Executable); err != nil || info.IsDir() {
		return nil, fmt.Errorf("mcpclient: executable not readable: %s", cfg.Executable)
	}
	cmd := exec.Command(cfg.Executable, cfg.Args...)
	cmd.Env = MinimalEnv(cfg.Env)
	if cfg.Cwd != "" {
		cmd.Dir = cfg.Cwd
	}
	configureProcessGroup(cmd)
	stderr := newBoundedTail(cfg.MaxStderrBytes)
	cmd.Stderr = stderr
	stdin, err := cmd.StdinPipe()
	if err != nil {
		return nil, fmt.Errorf("mcpclient: stdin pipe: %w", err)
	}
	stdout, err := cmd.StdoutPipe()
	if err != nil {
		_ = stdin.Close()
		return nil, fmt.Errorf("mcpclient: stdout pipe: %w", err)
	}
	if err := cmd.Start(); err != nil {
		_ = stdin.Close()
		_ = stdout.Close()
		return nil, fmt.Errorf("mcpclient: start: %w", err)
	}
	jobClose, err := attachProcessJob(cmd)
	if err != nil {
		terminateProcessTree(cmd, nil)
		_ = cmd.Wait()
		return nil, err
	}
	c := &Client{
		cfg:      cfg,
		cmd:      cmd,
		jobClose: jobClose,
		stderr:   stderr,
		exited:   make(chan struct{}),
		active:   make(map[uint64]context.CancelFunc),
	}
	go func() {
		err := cmd.Wait()
		c.exitMu.Lock()
		c.exitErr = err
		c.exitMu.Unlock()
		close(c.exited)
	}()

	transport := &mcp.IOTransport{
		Reader:        stdout,
		Writer:        nopCloserWriter{maxFrameWriter{dst: stdin, max: cfg.MaxMessageBytes}},
		MaxLineLength: cfg.MaxMessageBytes,
	}
	initCtx, cancel := context.WithTimeout(ctx, cfg.InitializeTimeout)
	defer cancel()
	connected, err := connectTransport(initCtx, cfg, transport, c)
	if err != nil {
		_ = c.forceClose()
		return nil, err
	}
	return connected, nil
}

// nopCloserWriter adapts an io.WriteCloser to the ReadCloser-shaped writer
// expected by mcp.IOTransport without closing the underlying pipe on Close.
type nopCloserWriter struct{ io.WriteCloser }

func (nopCloserWriter) Read([]byte) (int, error) { return 0, io.EOF }

// maxFrameWriter rejects outgoing JSON-RPC lines larger than the configured
// message bound before they reach the child's stdin.
type maxFrameWriter struct {
	dst io.Writer
	max int
}

func (w maxFrameWriter) Write(p []byte) (int, error) {
	if w.max > 0 && len(p) > w.max {
		return 0, fmt.Errorf("mcpclient: outbound frame exceeds maxMessageBytes (%d > %d)", len(p), w.max)
	}
	return w.dst.Write(p)
}

func (w maxFrameWriter) Close() error {
	if closer, ok := w.dst.(io.Closer); ok {
		return closer.Close()
	}
	return nil
}

// connectTransport is the transport-injected core of Connect, used by tests
// with the SDK's in-memory transport and by production with IOTransport.
func connectTransport(ctx context.Context, cfg Descriptor, transport mcp.Transport, owner *Client) (*Client, error) {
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
	c := owner
	if c == nil {
		c = &Client{cfg: cfg}
	}
	c.cfg = cfg.normalized()
	c.session = session
	c.names = map[string]*mcp.Tool{}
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

// StderrTail returns the retained bounded tail of broker stderr.
func (c *Client) StderrTail() string {
	if c == nil || c.stderr == nil {
		return ""
	}
	return c.stderr.String()
}

// Close follows the contract shutdown order: stop accepting calls, cancel
// active calls, wait cancelGrace, close MCP session/stdin, wait shutdownGrace,
// then terminate the process tree.
func (c *Client) Close() error {
	if c == nil {
		return nil
	}
	c.closeOnce.Do(func() {
		c.closeErr = c.gracefulClose()
	})
	return c.closeErr
}

func (c *Client) gracefulClose() error {
	c.mu.Lock()
	c.closed = true
	cancels := make([]context.CancelFunc, 0, len(c.active))
	for _, cancel := range c.active {
		cancels = append(cancels, cancel)
	}
	c.mu.Unlock()
	for _, cancel := range cancels {
		cancel()
	}
	if len(cancels) > 0 && c.cfg.CancelGrace > 0 {
		deadline := time.Now().Add(c.cfg.CancelGrace)
		for time.Now().Before(deadline) {
			c.mu.Lock()
			n := len(c.active)
			c.mu.Unlock()
			if n == 0 {
				break
			}
			time.Sleep(20 * time.Millisecond)
		}
	}
	var sessionErr error
	if c.session != nil {
		done := make(chan error, 1)
		go func() { done <- c.session.Close() }()
		select {
		case sessionErr = <-done:
		case <-time.After(c.cfg.ShutdownGrace):
			sessionErr = errors.New("mcpclient: session close timed out")
		}
	}
	if c.cmd != nil && c.cmd.Process != nil {
		if !c.waitExit(c.cfg.ShutdownGrace) {
			_ = terminateProcessTree(c.cmd, nil)
			c.waitExit(time.Second)
		}
	}
	if c.jobClose != nil {
		_ = c.jobClose()
		c.jobClose = nil
	}
	return sessionErr
}

func (c *Client) forceClose() error {
	if c.cmd != nil && c.cmd.Process != nil {
		_ = terminateProcessTree(c.cmd, nil)
		c.waitExit(time.Second)
	}
	if c.jobClose != nil {
		_ = c.jobClose()
		c.jobClose = nil
	}
	return nil
}

func (c *Client) waitExit(d time.Duration) bool {
	if c == nil || c.exited == nil {
		return true
	}
	select {
	case <-c.exited:
		return true
	default:
	}
	if d <= 0 {
		return false
	}
	select {
	case <-c.exited:
		return true
	case <-time.After(d):
		return false
	}
}

// Call invokes one discovered tool with trusted identity metadata. The model
// never supplies workspace/principal. Result size is bounded by the descriptor.
func (c *Client) Call(ctx context.Context, name string, args map[string]any) (string, error) {
	if _, ok := c.names[name]; !ok {
		return "", fmt.Errorf("mcpclient: unknown tool %q", name)
	}
	if args == nil {
		args = map[string]any{}
	}
	callCtx, cancel := context.WithTimeout(ctx, c.cfg.CallTimeout)
	id, ok := c.track(cancel)
	if !ok {
		cancel()
		return "", fmt.Errorf("mcpclient: client is closed")
	}
	defer func() {
		c.untrack(id)
		cancel()
	}()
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
	if c.cfg.MaxMessageBytes > 0 {
		if raw, err := json.Marshal(args); err == nil && len(raw) > c.cfg.MaxMessageBytes {
			return "", fmt.Errorf("mcpclient: call arguments exceed maxMessageBytes")
		}
	}
	result, err := c.session.CallTool(callCtx, params)
	if err != nil {
		return "", err
	}
	out, sizeErr := c.formatResult(result)
	if sizeErr != nil {
		return "", sizeErr
	}
	if result.IsError {
		if out == "" {
			out = "tool returned an error"
		}
		return out, fmt.Errorf("mcpclient: %s", out)
	}
	return out, nil
}

func (c *Client) formatResult(result *mcp.CallToolResult) (string, error) {
	var texts []string
	for _, content := range result.Content {
		if text, ok := content.(*mcp.TextContent); ok {
			texts = append(texts, text.Text)
		}
	}
	out := strings.Join(texts, "\n")
	if result.StructuredContent != nil {
		if raw, err := json.Marshal(result.StructuredContent); err == nil {
			if out == "" {
				out = string(raw)
			} else {
				out += "\n" + string(raw)
			}
		}
	}
	limit := c.cfg.MaxResultBytes
	if limit > 0 && len(out) > limit {
		return "", fmt.Errorf("mcpclient: result exceeds maxResultBytes (%d > %d)", len(out), limit)
	}
	return out, nil
}

func (c *Client) track(cancel context.CancelFunc) (uint64, bool) {
	c.mu.Lock()
	defer c.mu.Unlock()
	if c.closed {
		return 0, false
	}
	if c.active == nil {
		c.active = make(map[uint64]context.CancelFunc)
	}
	c.nextID++
	c.active[c.nextID] = cancel
	return c.nextID, true
}

func (c *Client) untrack(id uint64) {
	c.mu.Lock()
	delete(c.active, id)
	c.mu.Unlock()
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
// enabled AND (allowlist empty OR the entry names the tool, its namespaced
// form, its server-qualified form, or its server).
func (g Gate) Allowed(tool string) bool {
	if !g.Enabled {
		return false
	}
	if len(g.Allowlist) == 0 {
		return true
	}
	namespaced := NamespacePrefix + tool
	server := g.Server
	if server == "" {
		server = ServerName
	}
	for _, entry := range g.Allowlist {
		entry = strings.TrimSpace(entry)
		if entry == "" {
			continue
		}
		if entry == tool || entry == namespaced || entry == server || entry == server+"/"+tool || entry == server+":"+tool {
			return true
		}
	}
	return false
}

// RegisterTools snapshots the discovered tools into the registry under stable
// namespaced names. Tools not allowed by the gate are omitted; collisions with
// an existing registry entry are rejected rather than overwritten.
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
		exposedName := NamespacePrefix + name
		if reg.Has(exposedName) {
			continue
		}
		reg.RegisterDescriptor(tools.Descriptor{
			Name:        exposedName,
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
		registered = append(registered, exposedName)
	}
	return registered
}

// boundedTail continuously drains a stream and retains only the last max bytes.
type boundedTail struct {
	mu  sync.Mutex
	buf []byte
	max int
}

func newBoundedTail(max int) *boundedTail {
	if max < 0 {
		max = 0
	}
	return &boundedTail{max: max}
}

func (b *boundedTail) Write(p []byte) (int, error) {
	b.mu.Lock()
	defer b.mu.Unlock()
	if b.max == 0 {
		return len(p), nil
	}
	if len(p) >= b.max {
		b.buf = append(b.buf[:0], p[len(p)-b.max:]...)
		return len(p), nil
	}
	b.buf = append(b.buf, p...)
	if len(b.buf) > b.max {
		b.buf = b.buf[len(b.buf)-b.max:]
	}
	return len(p), nil
}

func (b *boundedTail) String() string {
	b.mu.Lock()
	defer b.mu.Unlock()
	return string(b.buf)
}

func (b *boundedTail) Bytes() []byte {
	b.mu.Lock()
	defer b.mu.Unlock()
	return append([]byte(nil), b.buf...)
}
