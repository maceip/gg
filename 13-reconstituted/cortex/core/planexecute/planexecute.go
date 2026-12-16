// Package planexecute reconstitutes google3/third_party/jetski/cortex/core/planexecute:
// enter_plan_mode / exit_plan_mode (enterTool/exitTool), HandoffStep /
// HandbackStep / ReviewStep, the gate/handoff/review hooks, and the
// STATE_WAITING_FOR_SUBAGENT conversation state.
package planexecute

import "fmt"

const (
	ModeOn  = "PLAN_MODE_ON"
	ModeOff = "PLAN_MODE_OFF"

	// WaitingForSubagent — STATE_WAITING_FOR_SUBAGENT.
	WaitingForSubagent = "STATE_WAITING_FOR_SUBAGENT"
)

// GateDecision — GateHook output (`gateReason`).
type GateDecision struct {
	Allowed bool
	Reason  string
}

// GateHook — planexecute.NewGateHook: decides whether the plan may proceed.
type GateHook func(plan map[string]any) GateDecision

// AllowAll is the default gate.
func AllowAll(map[string]any) GateDecision { return GateDecision{Allowed: true} }

// HandoffStep — hand work to a subagent or successor; `handoffNotice`.
type HandoffStep struct {
	To       string `json:"to"`
	Reason   string `json:"reason,omitempty"`
	Context  string `json:"context,omitempty"`
	Notice   string `json:"notice"`
}

// HandbackStep — return control to the parent (`handbackPending`).
type HandbackStep struct {
	From   string `json:"from"`
	Result string `json:"result,omitempty"`
}

// ReviewStep — independent review before completion.
type ReviewStep struct {
	Reviewer string `json:"reviewer"`
	Verdict  string `json:"verdict"` // APPROVED | REJECTED | PENDING
	Notes    string `json:"notes,omitempty"`
}

// Executor — the plan-mode state machine.
type Executor struct {
	Mode      string
	Plan      map[string]any
	State     string
	Gate      GateHook
	Handoffs  []HandoffStep
	Handbacks []HandbackStep
	Reviews   []ReviewStep
}

// New Executor with the default gate.
func New() *Executor {
	return &Executor{Mode: ModeOff, State: "idle", Gate: AllowAll}
}

// EnterPlanMode — (*enterTool).Execute.
func (p *Executor) EnterPlanMode(plan map[string]any) GateDecision {
	d := p.Gate(plan)
	if d.Allowed {
		p.Mode = ModeOn
		p.Plan = plan
		p.State = "planning"
	}
	return d
}

// ExitPlanMode — (*exitTool).Execute.
func (p *Executor) ExitPlanMode() (map[string]any, error) {
	if p.Mode != ModeOn {
		return nil, fmt.Errorf("not in plan mode")
	}
	d := p.Gate(p.Plan)
	p.Mode = ModeOff
	if d.Allowed {
		p.State = "executing"
	} else {
		p.State = "blocked"
	}
	return map[string]any{"gate": d, "plan": p.Plan}, nil
}

// Handoff records a handoff and enters WaitingForSubagent.
func (p *Executor) Handoff(to, reason, context string) HandoffStep {
	note := fmt.Sprintf("handoff to %s: %s", to, reason)
	s := HandoffStep{To: to, Reason: reason, Context: context, Notice: note}
	p.Handoffs = append(p.Handoffs, s)
	p.State = WaitingForSubagent
	return s
}

// Handback records the subagent's return; state returns to executing.
func (p *Executor) Handback(from, result string) HandbackStep {
	s := HandbackStep{From: from, Result: result}
	p.Handbacks = append(p.Handbacks, s)
	p.State = "executing"
	return s
}

// Review records an independent review.
func (p *Executor) Review(reviewer, verdict, notes string) ReviewStep {
	s := ReviewStep{Reviewer: reviewer, Verdict: verdict, Notes: notes}
	p.Reviews = append(p.Reviews, s)
	return s
}

// InvocationsSinceHandoff — invocationsSinceHandoff.
func (p *Executor) InvocationsSinceHandoff(n int) int {
	if v := n - len(p.Handoffs); v > 0 {
		return v
	}
	return 0
}
