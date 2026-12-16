"""Cascade + Cortex: the local execution core.

`CascadeManager` is the conversation/execution manager (config resolution,
trajectories, forking, subagent ownership, sensitivity, cost).
`Cortex` is the step loop that calls `Model` and runs tools under the
PolicyGuardian gate.

Names track the recovered symbol surface so this maps back to the binary.
No network, no provider routing — `Model` is injected.
"""
from __future__ import annotations

import time, uuid
from dataclasses import dataclass, field
from typing import Callable, Optional

from .agents import (Board, Member, SubagentHub, SubagentSpec, SpawnDecision,
                     decide_spawn, SUBAGENT_STATES)
from .config import AdminSettings, CascadeConfig, override_cascade_config
from .guardrails import Fastpath, GuardVerdict, MonitorRunner, PolicyGuardian
from .model import FunctionModel, Model, ModelRequest, UNSPECIFIED
from .planexecute import PlanExecutor
from .trajectory import Step, Trajectory, resident_trajectory_count


# --- Cortex: the tool surface ------------------------------------------
# `cortex/tools`, `cortex/handlers`, `CORTEX_STEP_TYPE_*`
@dataclass
class ToolCall:
    name: str
    args: dict = field(default_factory=dict)


class ToolRegistry:
    """Named handlers for the local tool surface."""

    def __init__(self):
        self._h: dict = {}
        self.register("run_command", self._run_command)
        self.register("read_file", self._read_file)
        self.register("write_file", self._write_file)
        self.register("search", self._search)

    def register(self, name: str, fn: Callable) -> None:
        self._h[name] = fn

    def dispatch(self, call: ToolCall, ctx: dict):
        if call.name not in self._h:
            return {"ok": False, "error": f"unknown tool {call.name!r}"}
        try:
            return {"ok": True, "result": self._h[call.name](call.args, ctx)}
        except Exception as exc:                       # tool failure is a step result
            return {"ok": False, "error": str(exc)}

    @staticmethod
    def _run_command(args, ctx):
        # Local-only: the command is recorded, never executed here. Running a
        # shell from an analysis harness would be a real side effect on the host.
        return {"command": args.get("command"), "executed": False,
                "note": "recorded only; harness does not execute shell commands"}

    @staticmethod
    def _read_file(args, ctx):
        return {"path": args.get("path"), "executed": False,
                "note": "recorded only"}

    @staticmethod
    def _write_file(args, ctx):
        return {"path": args.get("path"), "executed": False,
                "note": "recorded only"}

    @staticmethod
    def _search(args, ctx):
        return {"query": args.get("query"), "executed": False,
                "note": "recorded only"}


# --- Cortex step loop --------------------------------------------------
class Cortex:
    """`cortex.cortex` — one turn = N steps, each gated then executed."""

    def __init__(self, model: Model, guardian: PolicyGuardian,
                 tools: Optional[ToolRegistry] = None):
        self.model = model
        self.guardian = guardian
        self.tools = tools or ToolRegistry()

    def step(self, call: ToolCall, traj: Trajectory, cfg: CascadeConfig,
             ctx: Optional[dict] = None) -> Step:
        action = {"tool_name": call.name, "args": call.args}
        verdict: GuardVerdict = self.guardian.check(action)

        if not verdict.allowed:
            s = traj.append(Step(index=0, type="ERROR", tool_name=call.name,
                                 args=call.args, result={"denied": verdict.reason},
                                 status="CANCELLED", reversible=True))
            s.vetting_verdict = f"DENY sev={verdict.severity} sig={verdict.risk_signal}"
            return s

        out = self.tools.dispatch(call, ctx or {})
        s = traj.append(Step(
            index=0, type="TOOL_CALL", tool_name=call.name, args=call.args,
            result=out, status="COMPLETED" if out.get("ok") else "FAILED",
            model_tier=cfg.resolved_model_tier("inherit")
            if cfg.planner.parent_model is not UNSPECIFIED else "inherit",
        ))
        s.vetting_verdict = (f"ALLOW sev={verdict.severity} "
                             f"routine={verdict.routine} sig={verdict.risk_signal}")
        return s

    def reason(self, prompt: str, cfg: CascadeConfig) -> str:
        """One model invocation. The only place the outside world is touched."""
        resp = self.model.complete(ModelRequest(
            system="", prompt=prompt,
            tier=(cfg.planner.parent_model
                  if cfg.planner.parent_model is not UNSPECIFIED else "inherit"),
            max_output_tokens=cfg.planner.max_output_tokens,
        ))
        return resp.text


# --- CascadeManager ----------------------------------------------------
@dataclass
class RunResult:
    conversation_id: str
    steps: int
    spawned: list = field(default_factory=list)
    verdicts: list = field(default_factory=list)
    summary: str = ""


class CascadeManager:
    """`cortex/cortex.(*CascadeManager)`.

    The recovered surface is ~150 methods; this covers the local, orchestration-
    relevant subset. Everything cloud-shaped is deliberately absent.
    """

    def __init__(self, model: Model, cfg: Optional[CascadeConfig] = None,
                 admin: Optional[AdminSettings] = None, data_root: str = ".jetski_local"):
        self.model = model
        self.admin = admin or AdminSettings()
        base = cfg or CascadeConfig()
        # `admincontrols.(*Manager).OverrideCascadeConfig`
        self.cfg = override_cascade_config(base, self.admin)
        self.data_root = data_root

        self.guardian = PolicyGuardian(model=model, fastpath=Fastpath(),
                                       monitors=MonitorRunner())
        self.cortex = Cortex(model, self.guardian)
        self.planexec = PlanExecutor()
        self.board = Board()
        self.hub = SubagentHub(self.board)

        self.trajectories: dict = {}
        self._running_tasks = 0
        self._cost_tokens = 0

        # `cascade manager requires a subagent hub` — already constructed above

    # -- lifecycle ---------------------------------------------------
    def new_agent_conversation(self, project_id: str = "") -> Trajectory:
        """`newAgentConversation` / `beginCreation`."""
        t = Trajectory(project_id=project_id,
                       sensitivity_level=self.cfg.sensitivity_level)
        self.trajectories[t.conversation_id] = t
        return t

    def warm_up_agent_process(self) -> bool:
        """`WarmUpAgentProcess`."""
        return True

    def shutdown(self) -> None:
        """`Shutdown` / `ForceStopTree`."""
        self.hub.kill_all()

    def is_all_fully_idle(self) -> bool:
        """`IsAllFullyIdle`."""
        return (self._running_tasks == 0
                and all(a.state != "running" for a in self.hub.agents.values()))

    def is_quiesced(self) -> bool:
        """`IsQuiesced`."""
        return self.is_all_fully_idle() and not self.planexec.handoffs

    def wait_for_conversation_fully_idle(self) -> None:
        """`WaitForConversationFullyIdle` — no-op in a synchronous harness."""
        return None

    def running_tasks(self) -> int:
        """`RunningTasks`."""
        return self._running_tasks

    # -- config ------------------------------------------------------
    def get_resolved_cascade_config(self) -> CascadeConfig:
        """`GetResolvedCascadeConfig`."""
        return self.cfg

    def resolve_request_agent_config(self, requested: dict) -> CascadeConfig:
        """`ResolveRequestAgentConfig` / `getDynamicOverrideConfig`."""
        cfg = self.cfg
        if "permission_preset" in requested:
            if self.admin.permission_preset_locked:
                raise PermissionError(
                    "permission_preset is locked by administrator")
            cfg = CascadeConfig(**{**cfg.__dict__,
                                   "permission_preset": requested["permission_preset"]})
        return cfg

    # -- trajectories -------------------------------------------------
    def get_trajectory(self, conversation_id: str) -> Trajectory:
        if conversation_id not in self.trajectories:
            raise KeyError(f"trajectory {conversation_id} not found")
        return self.trajectories[conversation_id]

    def save_trajectory(self, conversation_id: str) -> str:
        """`SaveTrajectory`."""
        return self.get_trajectory(conversation_id).save(self.data_root)

    def load_trajectory(self, conversation_id: str) -> Trajectory:
        """`LoadTrajectory`."""
        t = Trajectory.load(self.data_root, conversation_id)
        self.trajectories[t.conversation_id] = t
        return t

    def delete_trajectory(self, conversation_id: str) -> None:
        """`DeleteTrajectory`."""
        self.get_trajectory(conversation_id).delete(self.data_root)
        self.trajectories.pop(conversation_id, None)

    def revert_to_step(self, conversation_id: str, index: int) -> dict:
        """`RevertToStep` / `GetRevertPreview`."""
        return self.get_trajectory(conversation_id).revert_to_step(index)

    def resident_trajectory_count(self) -> int:
        """`ResidentTrajectoryCount`."""
        return resident_trajectory_count(self.data_root)

    def conversation_summary(self, conversation_id: str) -> str:
        """`ConversationSummary`."""
        t = self.get_trajectory(conversation_id)
        kinds = {}
        for s in t.steps:
            kinds[s.type] = kinds.get(s.type, 0) + 1
        return (f"conversation {conversation_id}: {t.count()} steps "
                f"{kinds} sensitivity={t.sensitivity_level}")

    # -- forking -----------------------------------------------------
    def fork_conversation(self, conversation_id: str, name: str = "") -> Trajectory:
        """`ForkConversation` / `cloneForkWorkspace` / `provisionForkWorkspace`.

        `copyForkPermissionPreset` / `inheritsSensitivityFrom`.
        """
        src = self.get_trajectory(conversation_id)
        # `cannot fork conversation %q at step %d: a fork must be taken at a turn
        #  boundary, but step %d has non-terminal status %v`
        if src.steps and not src.last().is_terminal:
            raise RuntimeError(
                f"cannot fork conversation {conversation_id!r} at step "
                f"{src.count()-1}: a fork must be taken at a turn boundary")
        t = Trajectory(project_id=src.project_id,
                       sensitivity_level=src.sensitivity_level)
        for s in src.steps:                        # clone the recorded history
            t.append(Step(**{**s.__dict__, "index": 0}))
        self.trajectories[t.conversation_id] = t
        return t

    # -- subagents ---------------------------------------------------
    def invoke_subagent(self, specs: list, parent_id: str = "root",
                        model_tier: str = "inherit") -> list:
        """`InvokeSubagentHandler.Handle` — launches concurrently.

        "Array of subagents to invoke. Each entry specifies a separate subagent
        to launch concurrently."
        """
        if not specs:
            raise ValueError("at least one subagent spec is required")
        if self.admin.multiagent_controls_overridden:
            raise PermissionError("multiagent controls overridden by administrator")
        out = []
        for spec in specs:
            a = self.hub.spawn(spec, parent_id=parent_id, model_tier=model_tier)
            # `board.(*Member).HomeChannelIn` / `EffectiveChannels` — a member
            # gets its own dispatch channel plus the shared main channel.
            self.board.add_member(Member(name=a.id, role=spec.role,
                                         home_channel=a.id,
                                         channels=(a.id, "main")))
            out.append(a)
        return out

    def define_subagent(self, name: str, role: str, system_prompt: str) -> SubagentSpec:
        """`DefineSubagentSubHandler.Handle` — reusable subagent type."""
        return SubagentSpec(role=role or name, system_prompt=system_prompt)

    def manage_subagents(self, action: str, conversation_ids=None) -> list:
        """`ManageSubagentsSubHandler.Handle`."""
        if action == "list":
            return [{"id": a.id, "role": a.spec.role, "state": a.state,
                     "model_tier": a.model_tier, "workspace": a.workspace}
                    for a in self.hub.list()]
        if action == "list_peers":
            return [{"id": a.id, "parent": a.parent_id} for a in self.hub.list()]
        if action == "kill":
            for cid in (conversation_ids or []):
                self.hub.kill(cid)
            return [{"killed": cid} for cid in (conversation_ids or [])]
        if action == "kill_all":
            self.hub.kill_all()
            return [{"killed": "*"}]
        raise ValueError(f"unknown action {action!r}, want one of "
                         f"{('list','list_peers','kill','kill_all')}")

    def send_message(self, recipient: str, message: str, sender: str = "root") -> None:
        """`send_message` — `Recipient='@children'` broadcasts to direct subagents."""
        targets = ([a.id for a in self.hub.list() if a.parent_id == sender]
                   if recipient == "@children" else [recipient])
        for t in targets:
            self.board.post(sender, "fyi", message, channel=t)

    # -- swarm -------------------------------------------------------
    def ensure_swarm(self) -> Board:
        """`manageSwarmTool.ensureSwarm`."""
        if self.board.coordinator is None:
            self.board.set_coordinator("coordinator")
            self.board.add_member(Member(name="coordinator", role="coordinator"))
        return self.board

    def swarm_status(self) -> dict:
        """`swarm{action:"status"}`."""
        b = self.ensure_swarm()
        return {"swarm_id": b.swarm_id, "coordinator": b.coordinator,
                "members": b.roster(), "messages": len(b.messages)}

    def swarm_models(self) -> dict:
        """`swarm{action:"models"}` — `quota_remaining` / `quota_resets`."""
        return {"tiers": ["inherit", "flash_lite", "flash", "pro"],
                "quota_remaining": None, "quota_resets": None,
                "note": "quota is resolved by the model layer, out of scope here"}

    # -- the turn ----------------------------------------------------
    def handle_user_interaction(self, conversation_id: str, prompt: str,
                                tool_calls=None) -> RunResult:
        """`HandleUserInteraction` — one Cascade turn.

        resolve config -> plan gate -> cortex steps -> trajectory.
        """
        traj = self.get_trajectory(conversation_id)
        cfg = self.get_resolved_cascade_config()
        verdicts = []

        # `enter_plan_mode` is offered first when plan/execute is enabled
        if cfg.planner.plan_execute_enabled:
            d = self.planexec.enter_plan_mode({"prompt": prompt})
            verdicts.append(f"gate={'ALLOW' if d.allowed else 'BLOCK'} {d.reason}")
            self.planexec.exit_plan_mode()

        text = self.cortex.reason(prompt, cfg)
        traj.append(Step(index=0, type="THOUGHT", result=text,
                         model_tier=cfg.planner.parent_model))

        for call in (tool_calls or []):
            s = self.cortex.step(call, traj, cfg)
            verdicts.append(s.vetting_verdict)
            if cfg.cost_accounting:
                self._cost_tokens += s.cost_tokens

        return RunResult(conversation_id=conversation_id, steps=traj.count(),
                         spawned=[], verdicts=verdicts, summary=text)

    def handle_user_interaction_with_spawn(
            self, conversation_id: str, prompt: str,
            decision: SpawnDecision, tool_calls=None) -> RunResult:
        """Turn + the recovered spawn policy.

        "Use the Delegation routine unless the task is simple."
        """
        res = self.handle_user_interaction(conversation_id, prompt, tool_calls)
        traj = self.get_trajectory(conversation_id)

        if decision.routine == "Solo" or not decision.should_spawn:
            traj.append(Step(index=0, type="SYSTEM",
                             result={"routine": decision.routine,
                                     "vetoes": decision.vetoes},
                             status="COMPLETED"))
            return res

        specs = [SubagentSpec(role=f"{role} Worker",
                              system_prompt=f"Objective for {role}: {prompt}")
                 for role in decision.roles[:decision.count]]
        # the dispatch posts below are authored by the coordinator, so the
        # coordinator must exist as a board member first (`ValidateCoordinator`)
        self.ensure_swarm()
        spawned = self.invoke_subagent(specs, model_tier=cfg_parent(self.cfg))
        for a in spawned:
            self.board.post("coordinator", "decision", f"dispatched {a.spec.role}",
                            channel=a.id)
        res.spawned = [a.id for a in spawned]
        traj.append(Step(index=0, type="INVOKE_SUBAGENT",
                         args={"routine": decision.routine,
                               "triggers": decision.triggers,
                               "count": len(spawned)},
                         result={"ids": res.spawned}, status="COMPLETED"))
        return res


def cfg_parent(cfg: CascadeConfig) -> str:
    """Resolve `inherit` against the parent plan model."""
    return cfg.planner.parent_model if cfg.planner.parent_model is not UNSPECIFIED else "inherit"
