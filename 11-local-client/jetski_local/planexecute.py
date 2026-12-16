"""Plan/Execute protocol.

Mirrors `cortex/core/planexecute`: `enterTool`/`exitTool`
(`enter_plan_mode`/`exit_plan_mode`), `HandoffStep`/`HandbackStep`/`ReviewStep`,
`GateHook`/`HandoffHook`/`ReviewHook`, `protocolSection`, `gateReason`,
`handoffNotice`, `handbackPending`, `STATE_WAITING_FOR_SUBAGENT`.
"""
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Optional

PLAN_MODE_ON = "PLAN_MODE_ON"
PLAN_MODE_OFF = "PLAN_MODE_OFF"

# `STATE_WAITING_FOR_SUBAGENT`
WAITING_FOR_SUBAGENT = "STATE_WAITING_FOR_SUBAGENT"


@dataclass
class HandoffStep:
    """`planexecute.HandoffStep` — hand work to a subagent or successor."""
    to: str
    reason: str = ""
    context: str = ""
    completed: bool = False


@dataclass
class HandbackStep:
    """`planexecute.HandbackStep` — return control to the parent."""
    frm: str
    reason: str = ""
    result: str = ""
    pending: bool = True


@dataclass
class ReviewStep:
    """`planexecute.ReviewStep` — independent review before completion."""
    reviewer: str
    verdict: str = ""             # APPROVED | REJECTED | PENDING
    notes: str = ""


@dataclass
class GateDecision:
    allowed: bool
    reason: str = ""              # `gateReason`


class GateHook:
    """`planexecute.NewGateHook` — decides whether the plan may proceed."""

    def __init__(self, predicate=None):
        self.predicate = predicate or (lambda plan: GateDecision(True, ""))

    def evaluate(self, plan: dict) -> GateDecision:
        return self.predicate(plan)


class HandoffHook:
    """`planexecute.NewHandoffHook` — notices a handoff (`handoffNotice`)."""

    def __init__(self):
        self.notices: list = []

    def notify(self, step: HandoffStep) -> str:
        note = f"handoff to {step.to}: {step.reason}"
        self.notices.append(note)
        return note


class ReviewHook:
    """`planexecute.NewReviewHook`."""

    def __init__(self):
        self.reviews: list = []

    def record(self, step: ReviewStep) -> None:
        self.reviews.append(step)


class ProtocolSection:
    """`planexecute.NewProtocolSection` — a prompt section describing the
    plan/execute protocol to the model."""

    NAME = "plan_execute_protocol"

    def should_include(self, cfg) -> bool:
        return bool(getattr(cfg.planner, "plan_execute_enabled", True))

    def content(self) -> str:
        return (
            "# Plan / Execute protocol\n"
            "Use `enter_plan_mode` before multi-step work and `exit_plan_mode` "
            "when the plan is ready to run.\n"
            "Hand off via HandoffStep; return via HandbackStep. Independent "
            "review uses ReviewStep.\n"
            "While waiting on a subagent the state is "
            f"{WAITING_FOR_SUBAGENT}.\n"
        )


class PlanExecutor:
    """The plan-mode state machine."""

    def __init__(self, gate: Optional[GateHook] = None):
        self.mode = PLAN_MODE_OFF
        self.plan: dict = {}
        self.gate = gate or GateHook()
        self.handoff_hook = HandoffHook()
        self.review_hook = ReviewHook()
        self.handoffs: list = []
        self.handbacks: list = []
        self.reviews: list = []
        self.state = "idle"

    # `planexecute.(*enterTool).Execute`
    def enter_plan_mode(self, plan: dict) -> GateDecision:
        d = self.gate.evaluate(plan)
        if d.allowed:
            self.mode = PLAN_MODE_ON
            self.plan = plan
            self.state = "planning"
        return d

    # `planexecute.(*exitTool).Execute`
    def exit_plan_mode(self) -> dict:
        if self.mode != PLAN_MODE_ON:
            raise RuntimeError("not in plan mode")
        d = self.gate.evaluate(self.plan)
        self.mode = PLAN_MODE_OFF
        self.state = "executing" if d.allowed else "blocked"
        return {"gate": d, "plan": self.plan}

    def handoff(self, to: str, reason: str = "", context: str = "") -> str:
        step = HandoffStep(to, reason, context)
        self.handoffs.append(step)
        self.state = WAITING_FOR_SUBAGENT
        return self.handoff_hook.notify(step)

    def handback(self, frm: str, reason: str = "", result: str = "") -> HandbackStep:
        step = HandbackStep(frm, reason, result, pending=False)
        self.handbacks.append(step)
        self.state = "executing"
        return step

    def review(self, reviewer: str, verdict: str, notes: str = "") -> ReviewStep:
        step = ReviewStep(reviewer, verdict, notes)
        self.reviews.append(step)
        self.review_hook.record(step)
        return step

    # `checkPreconditions` / `invocationsSinceHandoff`
    def invocations_since_handoff(self, n: int) -> int:
        return max(0, n - len(self.handoffs))
