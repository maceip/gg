"""jetski_local — local-only model of Google Antigravity's Cascade + Cortex.

Built from static analysis of
`/Applications/Antigravity.app/Contents/Resources/bin/language_server`
(Go 1.28 arm64, `com.google.antigravity` 2.32.1).

Scope
-----
IN  : orchestration that runs on the workstation — Cascade turn loop, Cortex
      step execution, trajectory record/revert, plan-execute protocol,
      deterministic + LLM guardrails, subagent hub, swarm board, spawn policy,
      admin overrides.
OUT : every cloud surface — model-provider routing (CCPA / AICode / BAIC /
      Gemini / Anthropic / OpenAI), telemetry/analytics upload, Clearcut,
      `JetskiRemoteAgentProxyService`, mesh/remote-control. `Model` is an
      injected protocol for exactly this reason.

Symbol names in docstrings refer to the recovered Go symbols so this maps back
to the binary.
"""
from .model import (Model, ModelRequest, ModelResponse, FunctionModel,
                    ScriptedModel, MODEL_TIERS, UNSPECIFIED)
from .config import (CascadeConfig, PlannerConfig, ToolConfig, BuiltinSubagents,
                     AdminSettings, GatewayConfig, override_cascade_config)
from .trajectory import Step, Trajectory, resident_trajectory_count
from .guardrails import (Fastpath, FastpathVerdict, MonitorConfig, MonitorSignal,
                         MonitorRunner, PolicyGuardian, GuardVerdict, RISK_SIGNALS)
from .planexecute import (PlanExecutor, ProtocolSection, GateDecision, GateHook, HandoffHook,
                          ReviewHook, HandoffStep, HandbackStep, ReviewStep,
                          WAITING_FOR_SUBAGENT)
from .agents import (SubagentSpec, Subagent, SubagentHub, Board, BoardMessage,
                     Member, RateLimiter, SpawnDecision, decide_spawn,
                     WHEN_TO_SPAWN, WHEN_NOT_TO_SPAWN, MAX_AGENTS,
                     SPAWN_POLICY, SUBAGENT_STATES, MESSAGE_KINDS, KIND_RANK)
from .cascade import (CascadeManager, Cortex, ToolRegistry, ToolCall, RunResult)

__version__ = "0.1.0"

__all__ = [
    "Model", "ModelRequest", "ModelResponse", "FunctionModel", "ScriptedModel",
    "MODEL_TIERS", "UNSPECIFIED",
    "CascadeConfig", "PlannerConfig", "ToolConfig", "BuiltinSubagents",
    "AdminSettings", "GatewayConfig", "override_cascade_config",
    "Step", "Trajectory", "resident_trajectory_count",
    "Fastpath", "FastpathVerdict", "MonitorConfig", "MonitorSignal",
    "MonitorRunner", "PolicyGuardian", "GuardVerdict", "RISK_SIGNALS",
    "PlanExecutor", "ProtocolSection", "GateDecision", "GateHook", "HandoffHook", "ReviewHook",
    "HandoffStep", "HandbackStep", "ReviewStep", "WAITING_FOR_SUBAGENT",
    "SubagentSpec", "Subagent", "SubagentHub", "Board", "BoardMessage",
    "Member", "RateLimiter", "SpawnDecision", "decide_spawn",
    "WHEN_TO_SPAWN", "WHEN_NOT_TO_SPAWN", "MAX_AGENTS", "SPAWN_POLICY",
    "SUBAGENT_STATES", "MESSAGE_KINDS", "KIND_RANK",
    "CascadeManager", "Cortex", "ToolRegistry", "ToolCall", "RunResult",
]
