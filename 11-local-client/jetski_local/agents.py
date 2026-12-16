"""Multi-agent: subagent hub, swarm board, and the spawn decision policy.

Mirrors `cortex/handlers.{InvokeSubagentHandler,ManageSubagentsSubHandler}`,
`cortex/core/native_swarm/board`, `cortex/core/native_swarm/nativeswarm`,
`cortex/subagents`, and the recovered prompt section `## When to Spawn`.
"""
from __future__ import annotations

import itertools, time, uuid
from collections import deque
from dataclasses import dataclass, field
from typing import Optional

from .model import MODEL_TIERS, UNSPECIFIED


# --- the recovered decision table -------------------------------------
# Verbatim from the binary:
#   "## When to Spawn / Consider spawning a new agent in these situations"
WHEN_TO_SPAWN = (
    ("Task can be split into independent parallel subtasks",
     "Spawn multiple agents for parallel processing"),
    ("Different capabilities are needed",
     "Spawn an agent with the corresponding role"),
    ("Current agent's context is nearing exhaustion",
     "Spawn a new agent to take over (via handoff)"),
    ("Independent review is needed",
     "Spawn a reviewer agent"),
    ("Adversarial stress-testing is needed",
     "Spawn a critic agent"),
    ("Current agent is stuck (see Fault Tolerance)",
     "Spawn a replacement agent"),
)

# "## When Not to Spawn"
WHEN_NOT_TO_SPAWN = (
    "Task is simple enough for the current agent to complete alone",
    "Maximum agent limit (`128`) has been reached",
    "Subtasks are highly coupled, parallelization benefit is low",
    "Spawn overhead (context preparation, handoff) exceeds the benefit",
)

MAX_AGENTS = 128                 # `Maximum agent limit (128) has been reached`
SPAWN_POLICY = "orchestrator_only"   # `Spawn policy: orchestrator_only`
SUCCESSION_SPAWN_LIMIT = 16      # Teamwork `Spawn count: [N] / 16`

# `json:"state" jsonschema:"enum=running,enum=idle,..."`
SUBAGENT_STATES = ("running", "idle", "waiting_for_input",
                   "waiting_for_dependents", "waiting_for_message",
                   "canceling", "errored", "unspecified")

# `ManageSubagents.Action` enum
MANAGE_ACTIONS = ("list", "list_peers", "kill", "kill_all")


# --- SubagentSpec ------------------------------------------------------
@dataclass
class SubagentSpec:
    """`cortex/shared.SubagentEntry` — what `invoke_subagent` carries."""
    # "A 2-5 word description of the subagent's role. Should read similar to a
    #  job title, e.g. 'Codebase Researcher', 'Database Debugger'."
    role: str
    # "A detailed system prompt for this subagent."
    system_prompt: str
    # "'inherit' (default) | 'branch' | 'share'"
    workspace: str = "inherit"
    # "must set either inherit or named_model"
    model_option: str = "inherit"
    model_name: str = ""          # required when model_option == "named_model"

    def __post_init__(self) -> None:
        words = self.role.split()
        if not 2 <= len(words) <= 5:
            raise ValueError(
                f"agent name {self.role!r} is invalid: role must be a 2-5 word job title")
        if not self.system_prompt:
            raise ValueError("SystemPrompt is required, minLength=1")
        if self.workspace not in ("inherit", "branch", "share"):
            raise ValueError(f"unknown workspace mode {self.workspace!r}")
        if self.model_option not in ("inherit", "named_model"):
            raise ValueError("invoke_subagent: model option must set either "
                             "inherit or named_model")
        if self.model_option == "named_model" and not self.model_name:
            raise ValueError("invoke_subagent: model option is missing model_name")
        if self.model_option == "named_model":
            if self.model_name in MODEL_TIERS:
                raise ValueError(
                    f"invoke_subagent: model option name {self.model_name!r} is "
                    "reserved; use inherit instead")


# --- board: `cortex/core/native_swarm/board` ----------------------------
# `const KINDS=['decision','failure','review','stuck','quota','error','fyi']`
MESSAGE_KINDS = ("decision", "failure", "review", "stuck", "quota", "error", "fyi")
KIND_RANK = {k: i for i, k in enumerate(
    ("decision", "failure", "review", "stuck", "quota", "error", "fyi"))}


@dataclass
class BoardMessage:
    seq: int
    author: str
    kind: str
    text: str
    channel: str = "main"
    ts: float = field(default_factory=time.time)

    def __post_init__(self) -> None:
        if self.kind not in MESSAGE_KINDS:
            raise ValueError(f"unknown message kind {self.kind!r}")


@dataclass
class Member:
    name: str
    role: str = "worker"
    model: str = "inherit"
    state: str = "idle"
    killed: bool = False
    home_channel: str = "main"
    channels: tuple = ("main",)
    read_head: int = 0            # `MemberState.CatchUp` / `FastForwardAuthor`

    # `board.(*Member).Killed` / `MarkKilled` / `Live` / `Sees` / `Model`
    def mark_killed(self) -> None:
        self.killed = True
        self.state = "canceling"

    @property
    def live(self) -> bool:
        return not self.killed and self.state not in ("errored",)

    def sees(self, msg: BoardMessage) -> bool:
        return msg.channel in self.channels and msg.seq > self.read_head


class RateLimiter:
    """`board.(*RateLimiter).Allow` — posts per minute."""

    def __init__(self, per_minute: int = 60):
        self.per_minute = per_minute
        self._q = deque()

    def allow(self, now: Optional[float] = None) -> bool:
        now = now if now is not None else time.time()
        while self._q and now - self._q[0] > 60:
            self._q.popleft()
        if len(self._q) >= self.per_minute:
            return False
        self._q.append(now)
        return True


class Board:
    """The shared multi-agent medium: a rate-limited, channel-scoped,
    cursor-tracked log."""

    def __init__(self, swarm_id: str = "", rate_per_minute: int = 60):
        self.swarm_id = swarm_id or uuid.uuid4().hex[:12]
        self.messages: list = []
        self.members: dict = {}
        self.limiter = RateLimiter(rate_per_minute)
        self.coordinator: Optional[str] = None

    # -- membership --------------------------------------------------
    def add_member(self, member: Member) -> None:
        """`ValidateAddMembers` / `ValidateAddLocal`."""
        if member.name in self.members:
            raise ValueError(f"failed to add {member.name!r} to the swarm: duplicate")
        self.members[member.name] = member

    def set_coordinator(self, name: str) -> None:
        """`ValidateCoordinator` — exactly one."""
        if self.coordinator and self.coordinator != name:
            raise ValueError(
                f"swarm in {self.swarm_id} already has coordinator {self.coordinator!r}")
        self.coordinator = name

    def roster(self) -> list:
        """`board.(*Roster).SortedNames`."""
        return sorted(self.members)

    def mark_killed(self, name: str) -> None:
        """`board.(*Member).MarkKilled` — terminal."""
        if name not in self.members:
            raise KeyError(f"agent {name!r} not found in conversation directory")
        self.members[name].mark_killed()

    # -- posting -----------------------------------------------------
    def post(self, author: str, kind: str, text: str,
             channel: str = "main") -> BoardMessage:
        """`ValidatePost` / `ValidatePostChannel` / `RateLimiter.Allow`."""
        if author not in self.members:
            raise KeyError(f"agent {author!r} not found")
        if self.members[author].killed:
            raise PermissionError(
                f"you were killed and cannot add workers")
        if not self.limiter.allow():
            raise RuntimeError("board rate limit exceeded")
        msg = BoardMessage(len(self.messages) + 1, author, kind, text, channel)
        self.messages.append(msg)
        return msg

    # -- reading -----------------------------------------------------
    def read(self, name: str, channel: Optional[str] = None) -> list:
        """`readBoardTool` — returns unread messages and advances the cursor.

        `[board] new messages call on you; read_board before ending your turn`
        Defaults to the member's `HomeChannelIn`.
        """
        m = self.members[name]
        channel = channel or m.home_channel
        unseen = [x for x in self.messages
                  if x.channel == channel and x.seq > m.read_head and x.author != name]
        if unseen:
            m.read_head = unseen[-1].seq
        return unseen

    def unread_count(self, name: str) -> int:
        """`board.(*View).Unread` / `AnyUnread`."""
        m = self.members[name]
        return sum(1 for x in self.messages
                   if x.channel in m.channels and x.seq > m.read_head)


# --- subagent hub ------------------------------------------------------
@dataclass
class Subagent:
    id: str
    spec: SubagentSpec
    parent_id: str
    state: str = "running"
    workspace: str = "inherit"
    model_tier: str = "inherit"
    killed: bool = False
    created_at: float = field(default_factory=time.time)
    progress: str = ""


class SubagentHub:
    """`cortex/subagents.ProtoStoreSubagentHub`."""

    def __init__(self, board: Optional[Board] = None):
        self.agents: dict = {}
        self._ids = itertools.count(1)
        self.board = board

    # `launchSubagent` — each spawn gets an isolated workspace
    def spawn(self, spec: SubagentSpec, parent_id: str = "root",
              model_tier: str = "inherit") -> Subagent:
        """`InvokeSubagentHandler.launchSubagent`."""
        if self.count() >= MAX_AGENTS:
            raise RuntimeError("Maximum agent limit (128) has been reached")
        if spec.model_option == "named_model":
            model_tier = spec.model_name
        elif spec.model_option == "inherit" and model_tier == UNSPECIFIED:
            raise LookupError(
                "subagent requested inherit but the parent plan model is unspecified")
        agent = Subagent(
            id=f"sub-{next(self._ids):03d}",
            spec=spec,
            parent_id=parent_id,
            workspace=spec.workspace,
            model_tier=model_tier,
        )
        self.agents[agent.id] = agent
        return agent

    def count(self) -> int:
        """Grandchildren don't count toward 128:
        `Agents your subagents spawn don't count.`"""
        return len(self.agents)

    def get(self, agent_id: str) -> Subagent:
        if agent_id not in self.agents:
            raise KeyError(f"agent {agent_id!r} not found in conversation directory")
        return self.agents[agent_id]

    def list(self, parent_id: Optional[str] = None) -> list:
        """`ManageSubagentsSubHandler.handleList` / `list_peers`."""
        out = [a for a in self.agents.values() if not a.killed]
        if parent_id is not None:
            out = [a for a in out if a.parent_id == parent_id]
        return out

    def kill(self, agent_id: str) -> None:
        """`handleKill` — cascades to descendants (`and all their descendants`)."""
        victims = [agent_id]
        changed = True
        while changed:
            changed = False
            for a in self.agents.values():
                if a.parent_id in victims and a.id not in victims:
                    victims.append(a.id)
                    changed = True
        for v in victims:
            self.agents[v].killed = True
            self.agents[v].state = "canceling"

    def kill_all(self) -> None:
        """`handleKillAll`."""
        for a in self.agents.values():
            a.killed = True
            a.state = "canceling"

    def is_killed(self, agent_id: str) -> bool:
        """`CascadeManager.isSubagentKilled`."""
        a = self.agents.get(agent_id)
        return bool(a and a.killed)

    def backfill_if_empty(self, specs: list) -> list:
        """`CascadeManager.backfillSubagentsIfEmpty`."""
        if self.agents or not specs:
            return []
        return [self.spawn(s) for s in specs]


# --- spawn decision ----------------------------------------------------
@dataclass
class SpawnDecision:
    routine: str                  # "Solo" | "Delegation"
    triggers: list = field(default_factory=list)
    vetoes: list = field(default_factory=list)
    roles: list = field(default_factory=list)
    count: int = 0

    @property
    def should_spawn(self) -> bool:
        return self.routine == "Delegation" and not self.vetoes and self.count > 0


def decide_spawn(task: str, *, simple: bool = False, parallel_ok: bool = False,
                 needs_review: bool = False, needs_adversarial: bool = False,
                 context_exhausted: bool = False, stuck: bool = False,
                 capability_gap: bool = False, coupled: bool = False,
                 current_agents: int = 0,
                 pinned_count: Optional[int] = None) -> SpawnDecision:
    """The recovered decision function.

    "State your routine: Before acting, state which routine you are executing —
    Solo or Delegation. Use the Delegation routine unless the task is simple."
    """
    triggers, roles = [], []
    if parallel_ok:
        triggers.append(WHEN_TO_SPAWN[0][0]); roles.append("worker")
    if capability_gap:
        triggers.append(WHEN_TO_SPAWN[1][0]); roles.append("specialist")
    if context_exhausted:
        triggers.append(WHEN_TO_SPAWN[2][0]); roles.append("successor")
    if needs_review:
        triggers.append(WHEN_TO_SPAWN[3][0]); roles.append("reviewer")
    if needs_adversarial:
        triggers.append(WHEN_TO_SPAWN[4][0]); roles.append("critic")
    if stuck:
        triggers.append(WHEN_TO_SPAWN[5][0]); roles.append("replacement")

    vetoes = []
    if simple:
        vetoes.append(WHEN_NOT_TO_SPAWN[0])
    if current_agents >= MAX_AGENTS:
        vetoes.append(WHEN_NOT_TO_SPAWN[1])
    if coupled:
        vetoes.append(WHEN_NOT_TO_SPAWN[2])
    if not triggers:
        vetoes.append(WHEN_NOT_TO_SPAWN[3])

    routine = "Solo" if (simple and not triggers) else "Delegation"
    count = pinned_count if pinned_count is not None else len(roles)
    if pinned_count is not None:
        # "when your orchestration pattern specifies an exact count ... you MUST
        #  follow that count exactly — it is a mandatory configuration parameter"
        count = pinned_count
    return SpawnDecision(routine, triggers, vetoes, roles, count)
