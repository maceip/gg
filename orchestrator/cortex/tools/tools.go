// Package tools reconstitutes the local tool surface (cortex/tools,
// cortex/handlers in the original): the set of actions the model can invoke.
//
// Unlike the analysis-stage Python harness (which only recorded calls to
// keep zero side effects), this reconstitution EXECUTES — that is the point
// of a usable system — but every execution stays inside the caller-supplied
// workspace root and behind the PolicyGuardian gate. Commands run through
// the sandbox policy: workspace cwd, no network-injecting options here, and
// each result carries stdout/stderr/exit code for full debuggability.
package tools

import (
	"context"
	"fmt"
	"os"
	"os/exec"
	"path/filepath"
	"regexp"
	"sort"
	"strings"
	"time"
)

// Call — one tool invocation (inside the cortex step loop).
type Call struct {
	Name string         `json:"name"`
	Args map[string]any `json:"args"`
}

// Result — what dispatch returns (JSON-serializable; recorded in steps).
type Result struct {
	OK     bool   `json:"ok"`
	Output any    `json:"output,omitempty"`
	Error  string `json:"error,omitempty"`
}

// Registry — named handlers (ToolRegistry; handlers are swappable, which is
// the "modify the things" property the reconstitution exists for).
type Registry struct {
	handlers map[string]Handler
	// WorkspaceRoot confines all path-bearing tools. Empty disables path
	// tools (safer default; the manager always sets it).
	WorkspaceRoot string
	// RunCommandEnabled mirrors ToolConfig.run_command_enabled.
	RunCommandEnabled bool
	// CommandTimeout bounds `run_command` (subagent_interaction_timeout
	// default 600s in the recovered config).
	CommandTimeout time.Duration

	descriptors map[string]Descriptor
}

// Handler executes one tool call.
type Handler func(ctx context.Context, reg *Registry, call Call) Result

// New registry with the reconstituted default tool set.
func New(workspaceRoot string, runCommandEnabled bool) *Registry {
	r := &Registry{
		handlers:          map[string]Handler{},
		WorkspaceRoot:     workspaceRoot,
		RunCommandEnabled: runCommandEnabled,
		CommandTimeout:    10 * time.Minute,
	}
	r.Register("read_file", readFile)
	r.Register("write_file", writeFile)
	r.Register("list_dir", listDir)
	r.Register("search", search)
	r.Register("run_command", runCommand)
	return r
}

// Register (or replace) a handler — the modification point for new tools.
func (r *Registry) Register(name string, h Handler) { r.handlers[name] = h }

// Has reports whether a tool name is already registered.
func (r *Registry) Has(name string) bool {
	_, ok := r.handlers[name]
	return ok
}

// Names of registered tools (deterministic order for prompts).
func (r *Registry) Names() []string {
	out := make([]string, 0, len(r.handlers))
	for n := range r.handlers {
		out = append(out, n)
	}
	sort.Strings(out)
	return out
}

// Dispatch runs the call; unknown tools and panics both become step results
// instead of crashing the loop (debuggability property).
func (r *Registry) Dispatch(ctx context.Context, call Call) (res Result) {
	defer func() {
		if p := recover(); p != nil {
			res = Result{OK: false, Error: fmt.Sprintf("tool %s panicked: %v", call.Name, p)}
		}
	}()
	h, ok := r.handlers[call.Name]
	if !ok {
		return Result{OK: false, Error: fmt.Sprintf("unknown tool %q", call.Name)}
	}
	return h(ctx, r, call)
}

// resolve keeps every path operation inside the workspace root
// (the recovered `disable_tool_call_execution_outside_workspace` /
// `enforce_outside_workspace_file_review` controls, enforced here by
// construction).
func (r *Registry) resolve(p string) (string, error) {
	if r.WorkspaceRoot == "" {
		return "", fmt.Errorf("no workspace root configured")
	}
	p = strings.TrimPrefix(p, "workspace/")
	joined := filepath.Join(r.WorkspaceRoot, filepath.FromSlash(p))
	root, err := filepath.Abs(r.WorkspaceRoot)
	if err != nil {
		return "", err
	}
	abs, err := filepath.Abs(joined)
	if err != nil {
		return "", err
	}
	if abs != root && !strings.HasPrefix(abs, root+string(filepath.Separator)) {
		return "", fmt.Errorf("path %q resolves outside the workspace root", p)
	}
	return abs, nil
}

func argstr(call Call, key string) string {
	if call.Args == nil {
		return ""
	}
	s, _ := call.Args[key].(string)
	return s
}

// --- tools ------------------------------------------------------------------

func readFile(ctx context.Context, r *Registry, call Call) Result {
	path, err := r.resolve(argstr(call, "path"))
	if err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	b, err := os.ReadFile(path) // #nosec G304 — confine-checked above
	if err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	if len(b) > 1<<20 {
		b = b[:1<<20]
	}
	return Result{OK: true, Output: string(b)}
}

func writeFile(ctx context.Context, r *Registry, call Call) Result {
	path, err := r.resolve(argstr(call, "path"))
	if err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	if err := os.MkdirAll(filepath.Dir(path), 0o755); err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	content := argstr(call, "content")
	if err := os.WriteFile(path, []byte(content), 0o644); err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	// steps that write files revert via git/overlay at the manager level;
	// the trajectory marks them reversible=false only when committed.
	return Result{OK: true, Output: map[string]any{"path": argstr(call, "path"), "bytes": len(content)}}
}

func listDir(ctx context.Context, r *Registry, call Call) Result {
	path, err := r.resolve(argstr(call, "path"))
	if err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	entries, err := os.ReadDir(path)
	if err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	out := []string{}
	for _, e := range entries {
		out = append(out, e.Name())
	}
	return Result{OK: true, Output: out}
}

func search(ctx context.Context, r *Registry, call Call) Result {
	// grep-equivalent: regex over files under the workspace (Grep is only
	// allowed within a workspace — recovered error string.)
	pattern := argstr(call, "pattern")
	if pattern == "" {
		return Result{OK: false, Error: "search requires a pattern"}
	}
	re, err := regexp.Compile(pattern)
	if err != nil {
		return Result{OK: false, Error: fmt.Sprintf("bad pattern: %v", err)}
	}
	start, err := r.resolve(argstr(call, "path"))
	if err != nil {
		return Result{OK: false, Error: err.Error()}
	}
	const maxHits = 200
	hits := []map[string]any{}
	_ = filepath.WalkDir(start, func(p string, d os.DirEntry, err error) error {
		if err != nil || d.IsDir() || len(hits) >= maxHits {
			if d != nil && d.IsDir() {
				return filepath.SkipAll // best-effort walk
			}
			return nil
		}
		b, err := os.ReadFile(p) // #nosec G304 — inside workspace
		if err != nil || len(b) > 4<<20 {
			return nil
		}
		for i, line := range strings.Split(string(b), "\n") {
			if re.MatchString(line) {
				rel, _ := filepath.Rel(r.WorkspaceRoot, p)
				hits = append(hits, map[string]any{
					"path": filepath.ToSlash(rel), "line": i + 1, "text": strings.TrimSpace(line)})
				if len(hits) >= maxHits {
					break
				}
			}
		}
		return nil
	})
	return Result{OK: true, Output: hits}
}

func runCommand(ctx context.Context, r *Registry, call Call) Result {
	if !r.RunCommandEnabled {
		return Result{OK: false, Error: "run_command disabled by tool config"}
	}
	command := argstr(call, "command")
	if command == "" {
		return Result{OK: false, Error: "run_command requires a command"}
	}
	timeout := r.CommandTimeout
	if r.CommandTimeout <= 0 {
		timeout = 10 * time.Minute
	}
	ctx, cancel := context.WithTimeout(ctx, timeout)
	defer cancel()
	cmd := exec.CommandContext(ctx, "sh", "-c", command) // #nosec G204 — gated by PolicyGuardian upstream
	cmd.Dir = r.WorkspaceRoot
	var out, errOut strings.Builder
	cmd.Stdout = &out
	cmd.Stderr = &errOut
	err := cmd.Run()
	res := map[string]any{
		"command": command,
		"stdout":  out.String(),
		"stderr":  errOut.String(),
	}
	if ctx.Err() == context.DeadlineExceeded {
		res["exitCode"] = -1
		return Result{OK: false, Output: res, Error: "command timed out"}
	}
	if err != nil {
		if ee, ok := err.(*exec.ExitError); ok {
			res["exitCode"] = ee.ExitCode()
		} else {
			res["exitCode"] = -1
		}
		return Result{OK: false, Output: res, Error: err.Error()}
	}
	res["exitCode"] = 0
	return Result{OK: true, Output: res}
}
