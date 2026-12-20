// Package cortex reconstitutes google3/third_party/jetski/cortex
// (`cortex.cortex` — the step loop that calls the model and runs tools under
// the PolicyGuardian gate) plus CascadeManager
// (`cortex.(*CascadeManager)` — config resolution, trajectories, forking,
// subagent ownership, swarm). See engine.go for the loop and manager.go for
// the manager.
//
// Debuggability — the reason this whole stage exists instead of running the
// stripped 200 MB binary: Model is an interface (the real gateway implements
// it; tests inject a script), panics become ERROR steps carrying the Go
// stack, and every gate/step is trace-logged.
package cortex

import (
	"context"
	"errors"
	"fmt"
	"regexp"
	"strings"

	"github.com/maceip/gg/orchestrator/cortex/config"
	"github.com/maceip/gg/orchestrator/cortex/modelutils"
	"github.com/maceip/gg/orchestrator/cortex/policyguardian"
	"github.com/maceip/gg/orchestrator/cortex/tools"
	"github.com/maceip/gg/orchestrator/cortex/trajectory"
)

// Model — modelapiinterface: the only thing Cortex needs from outside.
// The production implementation is gateway.HTTPModel pointed at the local
// listener; no other dialer exists in this reconstitution.
type Model interface {
	Complete(ctx context.Context, req ModelRequest) (*ModelResponse, error)
}

// ErrNoFinalAnswer — truthful completion: the turn ended without a usable
// final answer (MaxSteps exhausted while still calling tools, or the model
// only ever emitted empty output). RunTurn returns nil ONLY when the caller
// really has a final answer; the member's `done` gate depends on that
// (a done task unlocks its dependents — FLEET-GAP-LEDGER Finding 1).
var ErrNoFinalAnswer = errors.New("turn ended without a final answer")

// ModelRequest — one completion request (system + turns).
type ModelRequest struct {
	System          string
	Messages        []Turn
	Model           modelutils.ModelTier `json:"model"` // tier label goes to the gateway as model id
	MaxOutputTokens int
}

// Turn — one conversation turn.
type Turn struct {
	Role    string `json:"role"` // user | assistant | tool
	Content string `json:"content"`
	Name    string `json:"name,omitempty"` // tool name for tool results
}

// ModelResponse — one completion result.
type ModelResponse struct {
	Text         string
	InputTokens  int
	OutputTokens int
}

// Engine — `cortex.cortex`: one turn = N steps, each gated then executed.
type Engine struct {
	Model    Model
	Guardian *policyguardian.Guardian
	Tools    *tools.Registry
	// MaxSteps bounds a single turn (fault tolerance — the recovered
	// "Fault Tolerance" section; a stuck agent stops instead of looping).
	MaxSteps int
	// Trace receives one line per engine event (nil = quiet).
	Trace func(format string, args ...any)
}

// New Engine.
func New(model Model, guardian *policyguardian.Guardian, reg *tools.Registry) *Engine {
	return &Engine{Model: model, Guardian: guardian, Tools: reg, MaxSteps: 24}
}

func (e *Engine) trace(format string, args ...any) {
	if e.Trace != nil {
		e.Trace(format, args...)
	}
}

// SystemPrompt — the reconstituted system prompt: tool surface, the
// tool-call protocol, the Solo/Delegation routine statement, and the
// plan/execute protocol. Text pieces are the recovered prompt fragments;
// the fences protocol is the modification-friendly JSON wire.
func (e *Engine) SystemPrompt(cfg *config.CascadeConfig) string {
	var b strings.Builder
	b.WriteString("# Jet Ski — reconstituted agent core\n\n")
	b.WriteString("Solo or Delegation. Use the Delegation routine unless the task is simple.\n")
	b.WriteString("Before acting, state which routine you are executing — Solo or Delegation.\n\n")
	if cfg != nil && cfg.Planner.PlanExecuteEnabled {
		b.WriteString("# Plan / Execute protocol\n")
		b.WriteString("Use enter_plan_mode before multi-step work and exit_plan_mode when the plan is ready to run. ")
		b.WriteString("Hand off via HandoffStep; return via HandbackStep. Independent review uses ReviewStep.\n\n")
	}
	b.WriteString("# Tools\n")
	for _, name := range e.Tools.Names() {
		if d, ok := e.Tools.Descriptor(name); ok && d.Description != "" {
			b.WriteString("- " + name + " — " + firstLine(d.Description) + "\n")
		} else {
			b.WriteString("- " + name + "\n")
		}
	}
	b.WriteString(`
# Tool-call protocol
To use a tool, emit exactly one fenced block per call:

` + "```tool_call" + `
{"name": "<tool>", "args": { ... }}
` + "```" + `

The result comes back as a "tool" message. Continue until the task is done,
then answer in plain prose without any tool_call fence. ` +
		"Do not promise to look things up; use the tools instead. " +
		"Do not fabricate file contents or command output.\n")
	return b.String()
}

var toolCallRe = regexp.MustCompile("(?s)```tool_call\\s*(\\{.*?\\})\\s*```")

// firstLine collapses a tool description to one prompt-friendly line.
func firstLine(s string) string {
	if i := strings.IndexByte(s, '\n'); i >= 0 {
		s = s[:i]
	}
	return strings.TrimSpace(s)
}

// RunTurn — `HandleUserInteraction`: one Cascade turn.
// resolve config → plan gate → cortex steps → trajectory.
// Nil error iff the turn produced a final answer; a turn that ends without
// one returns ErrNoFinalAnswer (truthful completion — the member's `done`
// gate and dependent-task unlocks depend on this).
func (e *Engine) RunTurn(ctx context.Context, traj *trajectory.Trajectory,
	cfg *config.CascadeConfig, userPrompt string) (summary string, verdicts []string, err error) {
	// a panic anywhere in a step becomes an ERROR step with the stack —
	// the loop itself survives (debuggability, not a crash in a 200MB binary)
	defer func() {
		if p := recover(); p != nil {
			traj.Append(trajectory.Step{
				Type: trajectory.StepError, Status: trajectory.StatusFailed,
				Result: fmt.Sprintf("engine panic: %v", p), Irreversible: true,
			})
			err = fmt.Errorf("engine panic: %v", p)
		}
	}()

	if cfg != nil && cfg.Planner.PlanExecuteEnabled {
		// plan gate offered first when plan/execute is enabled
		traj.Append(trajectory.Step{Type: trajectory.StepPlanEnter,
			Result: map[string]any{"prompt": userPrompt}})
		traj.Append(trajectory.Step{Type: trajectory.StepPlanExit,
			Result: map[string]any{"gate": "ALLOW"}})
	}

	traj.Append(trajectory.Step{Type: trajectory.StepUserInput, Result: userPrompt,
		Irreversible: true})

	system := e.SystemPrompt(cfg)
	history := []Turn{{Role: "user", Content: userPrompt}}
	modelTier := modelutils.TierInherit
	if cfg != nil {
		modelTier = cfg.Planner.ParentModel
	}

	for step := 0; step < e.MaxSteps; step++ {
		resp, err := e.Model.Complete(ctx, ModelRequest{
			System: system, Messages: history,
			Model: modelTier,
			MaxOutputTokens: func() int {
				if cfg != nil {
					return cfg.Planner.MaxOutputTokens
				}
				return 32768
			}(),
		})
		if err != nil {
			traj.Append(trajectory.Step{Type: trajectory.StepError, Status: trajectory.StatusFailed,
				Result: err.Error(), Irreversible: true})
			return "", verdicts, err
		}
		traj.Append(trajectory.Step{Type: trajectory.StepThought, Result: resp.Text,
			ModelTier: string(modelTier), CostTokens: resp.InputTokens + resp.OutputTokens})
		e.trace("engine: model step=%d out=%d tokens", step, resp.OutputTokens)

		calls := ParseToolCalls(resp.Text)
		if len(calls) == 0 {
			// no tool calls and real prose → the final answer. Empty output
			// is NOT one (truthful completion): retry the same context until
			// the step bound, then ErrNoFinalAnswer below.
			if strings.TrimSpace(resp.Text) != "" {
				return resp.Text, verdicts, nil
			}
			continue
		}
		history = append(history, Turn{Role: "assistant", Content: resp.Text})

		for _, call := range calls {
			action := map[string]any{"toolName": call.Name, "args": call.Args}
			if d, ok := e.Tools.Descriptor(call.Name); ok && d.MCP {
				action["mcp"] = true
			}
			verdict := e.Guardian.Check(ctx, action)
			verdicts = append(verdicts, verdict.String())
			e.trace("engine: gate %s -> %s", call.Name, verdict.String())

			if !verdict.Allowed {
				s := traj.Append(trajectory.Step{
					Type: trajectory.StepError, ToolName: call.Name, Args: call.Args,
					Result:         map[string]any{"denied": verdict.Reason, "severity": verdict.Severity},
					Status:         trajectory.StatusCancelled,
					VettingVerdict: verdict.String(),
				})
				_ = s
				history = append(history, Turn{Role: "tool", Name: call.Name,
					Content: "DENIED by policy guardian: " + verdict.Reason})
				continue
			}

			res := e.Tools.Dispatch(ctx, call)
			st := trajectory.StatusCompleted
			if !res.OK {
				st = trajectory.StatusFailed
			}
			traj.Append(trajectory.Step{
				Type: trajectory.StepToolCall, ToolName: call.Name, Args: call.Args,
				Result: res, Status: st, VettingVerdict: verdict.String(),
			})
			history = append(history, Turn{Role: "tool", Name: call.Name,
				Content: renderResult(res)})
		}
	}
	endNote := fmt.Sprintf("turn ended at MaxSteps=%d without a final answer", e.MaxSteps)
	traj.Append(trajectory.Step{Type: trajectory.StepSystem, Result: endNote})
	return endNote, verdicts, ErrNoFinalAnswer
}

// ParseToolCalls extracts ```tool_call fences from model output.
func ParseToolCalls(text string) []tools.Call {
	var out []tools.Call
	for _, m := range toolCallRe.FindAllStringSubmatch(text, -1) {
		var call tools.Call
		if err := jsonUnmarshal([]byte(m[1]), &call); err != nil {
			continue // malformed fence: ignored, model sees prose continue
		}
		if call.Name != "" {
			call.Args = normalize(call.Args)
			out = append(out, call)
		}
	}
	return out
}

func normalize(m map[string]any) map[string]any {
	if m == nil {
		return map[string]any{}
	}
	return m
}

func renderResult(res tools.Result) string {
	b, err := jsonMarshal(res)
	if err != nil {
		return fmt.Sprintf("tool result (unrenderable): ok=%v err=%s", res.OK, res.Error)
	}
	s := string(b)
	if len(s) > 16<<10 {
		s = s[:16<<10] + "...[truncated]"
	}
	return s
}
