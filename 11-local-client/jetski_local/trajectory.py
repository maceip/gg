"""Trajectories — the revertible audit record of a Cascade run.

Mirrors `cortex/trajectory`, `dbtrajectory`, and the `CascadeManager`
trajectory surface (`GetTrajectory`, `SaveTrajectory`, `RevertToStep`,
`GetRevertPreview`, `DeleteTrajectory`, `ResidentTrajectoryCount`).
"""
from __future__ import annotations

import json, os, time, uuid
from dataclasses import dataclass, field, asdict
from typing import Any, Optional


# `CORTEX_STEP_TYPE_*` — the recovered step kinds.
STEP_TYPES = (
    "THOUGHT", "USER_INPUT", "TOOL_CALL", "TOOL_RESULT",
    "RUN_COMMAND", "READ_FILE", "VIEW_FILE", "GREP_SEARCH", "FIND",
    "FILE_EDIT", "CODE_ACTION", "CLIPBOARD", "GIT_COMMIT",
    "INVOKE_SUBAGENT", "MANAGE_SUBAGENTS", "SEND_MESSAGE",
    "PLAN_ENTER", "PLAN_EXIT", "HANDOFF", "HANDBACK", "REVIEW",
    "SYSTEM", "ERROR",
)

# `SUBAGENT_STATE_*` (shared vocabulary with agents.py)
TERMINAL_STEP_STATUS = ("COMPLETED", "CANCELLED", "FAILED")


@dataclass
class Step:
    index: int
    type: str
    tool_name: str = ""
    args: dict = field(default_factory=dict)
    result: Any = None
    status: str = "COMPLETED"          # COMPLETED | CANCELLED | FAILED | RUNNING
    reversible: bool = True
    started_at: float = field(default_factory=time.time)
    finished_at: Optional[float] = None
    # `RecordCortexTrajectoryStep` metadata
    model_tier: str = "inherit"
    cost_tokens: int = 0
    vetting_verdict: str = ""          # filled in by PolicyGuardian

    @property
    def is_terminal(self) -> bool:
        return self.status in TERMINAL_STEP_STATUS


@dataclass
class Trajectory:
    conversation_id: str = field(default_factory=lambda: uuid.uuid4().hex)
    project_id: str = ""
    sensitivity_level: str = "UNSPECIFIED"
    steps: list = field(default_factory=list)
    created_at: float = field(default_factory=time.time)

    # -- append / read -------------------------------------------------
    def append(self, step: Step) -> Step:
        step.index = len(self.steps)
        self.steps.append(step)
        return step

    def last(self) -> Optional[Step]:
        return self.steps[-1] if self.steps else None

    def count(self) -> int:
        return len(self.steps)

    # `GetTrajectoryForServing` / `GetReadOnlyTrajectoryForServing`
    def readonly(self) -> list:
        return [asdict(s) for s in self.steps]

    # -- revert --------------------------------------------------------
    def revert_preview(self, to_index: int) -> dict:
        """`CascadeManager.GetRevertPreview`."""
        if not 0 <= to_index < len(self.steps):
            raise IndexError(f"step index {to_index} out of bounds for trajectory "
                             f"of length {len(self.steps)}")
        doomed = self.steps[to_index + 1:]
        irreversible = [s.index for s in doomed if not s.reversible]
        return {
            "target_index": to_index,
            "steps_removed": len(doomed),
            "irreversible_among_removed": irreversible,
            "safe_to_revert": not irreversible,
        }

    def revert_to_step(self, to_index: int) -> dict:
        """`CascadeManager.RevertToStep`. Refuses if a removed step is irreversible.

        `local git commits are recoverable; routed because a user constraint is
        active` — reversible steps can be dropped, irreversible ones cannot.
        """
        preview = self.revert_preview(to_index)
        if not preview["safe_to_revert"]:
            raise PermissionError(
                f"cannot revert past irreversible step(s) {preview['irreversible_among_removed']}")
        self.steps = self.steps[:to_index + 1]
        return preview

    # -- persistence ---------------------------------------------------
    def save(self, root: str) -> str:
        """`SaveTrajectory`. One JSON file per conversation."""
        d = os.path.join(root, "trajectories")
        os.makedirs(d, exist_ok=True)
        path = os.path.join(d, f"{self.conversation_id}.json")
        with open(path, "w", encoding="utf-8") as fh:
            json.dump({
                "conversation_id": self.conversation_id,
                "project_id": self.project_id,
                "sensitivity_level": self.sensitivity_level,
                "created_at": self.created_at,
                "steps": [asdict(s) for s in self.steps],
            }, fh, indent=2)
        return path

    @classmethod
    def load(cls, root: str, conversation_id: str) -> "Trajectory":
        """`LoadTrajectory`."""
        path = os.path.join(root, "trajectories", f"{conversation_id}.json")
        with open(path, encoding="utf-8") as fh:
            blob = json.load(fh)
        t = cls(conversation_id=blob["conversation_id"],
                project_id=blob.get("project_id", ""),
                sensitivity_level=blob.get("sensitivity_level", "UNSPECIFIED"),
                created_at=blob.get("created_at", time.time()))
        t.steps = [Step(**{**s, "args": s.get("args") or {}}) for s in blob["steps"]]
        return t

    def delete(self, root: str) -> None:
        """`DeleteTrajectory`."""
        path = os.path.join(root, "trajectories", f"{self.conversation_id}.json")
        if os.path.exists(path):
            os.remove(path)


def resident_trajectory_count(root: str) -> int:
    """`CascadeManager.ResidentTrajectoryCount`."""
    d = os.path.join(root, "trajectories")
    return len([f for f in os.listdir(d) if f.endswith(".json")]) if os.path.isdir(d) else 0
