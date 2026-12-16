# Agent-Spawn Prediction Spec

The recovered decision policy that governs whether/how Jetski-Cascade-Cortex
spins up agents and subagents for a given user prompt. Everything here is
**verbatim or directly derived** from strings in `language_server`.
This closes the gap left open in the provider differential / capability map.

---

## 1. The routine gate (first decision, always)

Recovered verbatim:

> **State your routine**: Before acting, state which routine you are executing —
> **Solo or Delegation**. Use the Delegation routine unless the task is simple.

So the very first prediction an analyzer can make is binary: *Solo* (no spawn)
or *Delegation* (spawn). The prior is **Delegation** — unless the task is simple.

---

## 2. "When to Spawn" — the complete decision table (verbatim)

```
## When to Spawn

Consider spawning a new agent in these situations:

| Signal                                                | Spawn Recommendation                          |
| ----------------------------------------------------- | --------------------------------------------- |
| Task can be split into independent parallel subtasks  | Spawn multiple agents for parallel processing |
| Different capabilities are needed                     | Spawn an agent with the corresponding role    |
| Current agent's context is nearing exhaustion         | Spawn a new agent to take over (via handoff)  |
| Independent review is needed                          | Spawn a reviewer agent                        |
| Adversarial stress-testing is needed                  | Spawn a critic agent                          |
| Current agent is stuck (see Fault Tolerance)          | Spawn a replacement agent                     |

## When Not to Spawn

- Task is simple enough for the current agent to complete alone
- Maximum agent limit (`128`) has been reached
- Subtasks are highly coupled, parallelization benefit is low
- Spawn overhead (context preparation, handoff) exceeds the benefit
```

**That is the predictor's decision function.** Six spawn triggers, four vetoes.

---

## 3. Hard bounds (deterministic — no LLM judgment)

| Constraint | Value | Evidence |
|---|---|---|
| Max agents per orchestrator | **128** | `Maximum agent limit (\`128\`) has been reached` |
| Grandchild spawns | **do not count** toward 128 | `Agents your subagents spawn don't count.` |
| Spawn policy | **`orchestrator_only`** | `Spawn policy: \`orchestrator_only\`` |
| Config inheritance | each spawned agent inherits current preset config | `Each spawned agent inherits the current preset config` |
| Workspace modes | `inherit` (default) / `branch` / `share` | `Workspace,omitempty` schema |
| Model options | `inherit` or `named_model` only | `invoke_subagent: model option must set either inherit or named_model` |
| Model tiers | `inherit \| flash_lite \| flash \| pro` | `unsupported model: %q, must be one of ...` |
| Reserved names | coordinator/builtin names blocked | `model option name %q is reserved; use inherit instead`, `IsReservedOrBuiltin` |
| Workspace containment | agent dir must stay in agents dir | `agent %q resolves outside the defined agents directory` |
| Swarm coordinator | exactly one | `%w: swarm in %s already has coordinator %q` |
| Kill semantics | terminal, cascades to descendants | `MarkKilled`, `kill_all` = "all their descendants" |
| Succession ceiling (Teamwork) | 16 spawns then self-succession | `Spawn count: [N] / 16` |

---

## 4. What a spawned subagent is specified by (tool schema, verbatim)

`invoke_subagent` takes **`Subagents []SubagentEntry`**:
> *"Array of subagents to invoke. Each entry specifies a separate subagent to
> **launch concurrently**."*

`SubagentEntry` fields recovered from the JSON-Schema tags:

| Field | Constraint | Description (verbatim) |
|---|---|---|
| `Role` | `required` | *"A 2-5 word description of the subagent's role. Should read similar to a job title, e.g. 'Codebase Researcher', 'Database Debugger', etc. Should also be detailed enough to distinguish between different subagents who might share similar purposes."* |
| `SystemPrompt` | `required`, `minLength:1` | *"A detailed system prompt for this subagent."* |
| `Workspace` | optional | *"'inherit' (default) uses the same workspace as the parent. 'branch' creates a new isolated workspace branched or cloned from the parent. 'share' creates a new workspace sharing the parent's underlying repository directory (similar to a git worktree or Mercurial 'hg share'), allowing independent branching without duplicating storage. If omitted, defaults to 'inherit'."* |
| model option | optional | must set `inherit` **or** `named_model` with `model_name` |

`define_subagent`:
> *"Define a new subagent type that can then be invoked repeatedly. Subagents
> always have tools to research the codebase and to communicate with other agents."*

`ManageSubagents.Action` enum: `list` / `list_peers` / `kill` / `kill_all`
> `list` lists active direct subagents with their live state; `list_peers` lists
> active sibling subagents sharing the same parent conversation; `kill`
> terminates the subagents named in ConversationIds **and all their descendants**;
> `kill_all` terminates all.

`send_message`:
> *"Send a message to another agent, such as a subagent or a peer, or pass
> Recipient='@children' to broadcast to all active direct subagents. Not a channel
> to the user."*

Subagent lifecycle states (enum, verbatim):
`running, idle, waiting_for_input, waiting_for_dependents, waiting_for_message, canceling, errored, unspecified`

---

## 5. Task-description contract (what each spawn receives)

> Each spawned agent's task description must include:
> - **Clear objective** (what to do)
> - **Scope boundaries** (what not to do)
> - **Input information** (relevant file paths, context)
> - **Output requirements** (what report to write, where to put it)
> - **Completion criteria** (what constitutes "done")

Plus the Spawn Process ordering: **Planning** (count + role combinations + folder
structure + task descriptions) → **Task Description** → **Resource Management**.

---

## 6. Escalation triggers (verbatim)

- All agents cannot reach consensus on a critical issue
- Task complexity exceeds the current configuration's handling capacity
- A decision point requires human judgment (route through the user-facing agent)

---

## 7. The standalone multi-agent framework (Teamwork)

A second, larger orchestration stack exists under `.agents/teamwork/` — used for
long-running structured work (research, manuscripts, big refactors). Its
prompts were recovered in full.

**Roles:** `orchestrator`, `user_liaison`, `human_reporter`, `successor`
**Worker types:** `teamwork_explorer`, `worker`, `reviewer`, `challenger`, `sub_orch`,
`teamwork_layer`, `teamwork_curator`

**When to Spawn (Teamwork variant, verbatim):**
> *"Dynamically decide whether to spawn new agents based on task requirements.
> However, when your orchestration pattern specifies an exact count (e.g.
> 'Spawn N Explorer(s)'), you MUST follow that count exactly — it is a mandatory
> configuration parameter, not a suggestion."*

**Fault tolerance ladder (verbatim):**
| Step | Action | When |
|---|---|---|
| 1. Retry | Send message asking about status | First sign of stall |
| 2. Replace | Read stuck agent's progress.md, spawn replacement from interruption point | Retry ineffective |
| 3. Degrade | (continue without) | Replacement ineffective |

**Aggregation shapes** are mandatory, not suggestive:
> *"A tournament tree shape such as `[32, 16, 8, 5, 1]` is a mandatory
> level-by-level contraction schedule… Level 0 contains 32 input candidates.
> Level 1 must contain exactly 16 accepted aggregation nodes…"*

**Liveness:** `progress.md` is the heartbeat; `schedule(CronExpression="*/10 * * * *")`
while any dispatched subagent is running. Safety timer after each dispatch:
`schedule(DurationSeconds=600, ...)`.

**State files:** `BRIEFING.md`, `progress.md`, `DISPATCH.md`, `handoff.md`,
`SCOPE.md`, `GATE_STATUS.md`, `DEAD_ENDS.md`, `pitfall_registry.json`,
`PROJECT.md`, `TEST_INFRA.md`, `TEST_READY.md`, `ORIGINAL_REQUEST.md`.

**Handoff types:** Hard (task complete) vs Soft (succession).
**Succession:** at spawn count 16, or when context is exhausted → write `handoff.md`,
persist state, cancel crons, spawn successor into `_<N>_gen<N>` folder.

**Temperature asymmetry (verbatim):**
> *"Enforce temperature asymmetry across the pipeline: Creative Generation: Use
> high temperature (1.0) during initial candidate generation (Exploration,
> Decomposition, Solving) to encourage mathematical divergence…"*

---

## 8. Named coordinator archetypes (built-in)

Recovered system-prompt roles that *are* the spawn policy for specific domains:

| Archetype | Description (verbatim) |
|---|---|
| `DeepCoder` | *"coding coordinator that executes iterative coding pipelines."* |
| `DeepInvestigator` | *"investigation coordinator that executes iterative investigation pipelines."* |
| `teamwork_curator` | *"Coordinates critic subswarms across manuscript sections and synthesizes a master verification artifact."* |
| Swarm worker | *"Cheap, fast coding worker for the lead's delegated subtasks. Reuse the same one via send_message."* |
| Lean 4 decomposition reviewer | *"informal decomposition reviewer worker using LEMMA architecture."* |
| Adversarial proof checker | *"auditing proposed proof section bodies to audit claimed results, bridge claims, and open obligations before final assembly."* |
| Math auditor | *"Independent, strict mathematical auditor reviewing fully assembled LaTeX manuscripts like a blind peer reviewer."* |
| Pre-flight auditor | *"Probes backend tool services, runtimes, and package requirements, returning readiness verdicts before dispatch."* |
| Session shape | `AUTONOMOUS TASK SPEC` — *"a single long task specification for an unattended agent"* |

---

## 9. Builtin subagent types and auto-invoke

| Type | Config gates | Auto-invoke |
|---|---|---|
| Browser | `BrowserSubagentEnabled`, `BrowserVisionSubagentEnabled`, `BrowserSubagentWebviewEnabled` | **yes** — `BrowserSubagentAutoInvokeEnabled`, `autoInvokeDelegationHeadFor`, `autoInvokeDescriptionFor`, `isSubagentOnlyBrowserHook`, `UseBrowserSubagentMilestoneCollab`; skippable via `SkipBrowserSubagent` |
| Computer | `ComputerSubagentEnabled` (`enable_computer_use_subagent`) | — |
| Image generator | `ImageGeneratorSubagentEnabled` | — |
| Owl | `OwlSubagentEnabled` | — |
| Teamwork | `TeamworkSubagentEnabled` | — |

Set computed by `agents.CalculateAllowedSubagents` / `defaultBuiltinSubagentNames`;
reserved names enforced by `IsReserved` / `IsReservedOrBuiltin`.

---

## 10. So: can an analyzer predict the spin-up?

**Yes, for all of the following, from the prompt alone:**

1. **Solo vs Delegation** — the routine gate is explicit and stated first.
2. **Which of the 6 spawn triggers fire** — the table is a literal decision list
   (parallel subtasks / capability gap / context exhaustion / review needed /
   adversarial testing / stuck).
3. **Which vetoes apply** — simple task, ≤128 cap, coupling, spawn overhead.
4. **Role taxonomy** — `Role` is a 2–5 word job title; the builtin archetypes
   and role names (`reviewer`, `critic`, `challenger`, `explorer`, `worker`,
   `sub_orch`, `curator`, `successor`) are enumerable.
5. **Workspace isolation** — `inherit` / `branch` / `share`, defaulting to inherit.
6. **Model tier** — `inherit` or one of `flash_lite|flash|pro`.
7. **Concurrency** — `Subagents[]` launches **concurrently** in one call;
   `orchestrator_only` means only the orchestrator may spawn.
8. **Ceiling** — 128 per orchestrator (grandchildren excluded); 16 for Teamwork
   succession.
9. **Whether an auto-invoke builtin (browser) will fire** — gated by config flags
   and `autoInvokeDelegationHeadFor`.

**What still requires runtime judgment** — and is now narrow:

- The exact *N* when the pattern doesn't fix it ("how many of the 6 signals fire,
  and how many roles per signal").
- The exact `SystemPrompt` body written per subagent.
- Whether a pattern pins an exact count (`"Spawn N Explorer(s)"`) — that is
  prompt-supplied, so if the analyzer also sees the pattern text, it is
  predictable too.

**Net:** from a prompt plus its config/pattern, an analyzer can now predict
solo-vs-delegate, the trigger set, the role set, the isolation mode, the model
tier, the concurrency, and the ceiling. The residual uncertainty is fan-out
width within the trigger set — not the decision to spawn.

---

## 11. Evidence files

Extracted verbatim from the binary (see `10-prompt-templates/` in the evidence folder):

| File | Contents |
|---|---|
| `when_to_spawn_table.txt` | the decision table + When Not to Spawn + Spawn Process + escalation |
| `solo_or_delegation.txt` | the routine gate |
| `parallel_execution.txt` / `sentinel_handled.txt` | swarm/pipeline trigger + Sentinel default |
| `team_dispatch.txt` | Team Dispatch core principle |
| `orchestration_strategy.txt` | problem taxonomy (CP / SWE / …) |
| `tournament_tree.txt` | mandatory `[32,16,8,5,1]` contraction semantics |
| `teamwork_roles.txt` | orchestrator / user_liaison / human_reporter / successor |
| `handoff_types.txt` | Hard vs Soft handoff protocol |
| `succession.txt` | spawn count 16 succession procedure |
| `subagent_*_schema.txt` | JSON-Schema for `invoke_subagent`, `Role`, `Workspace`, state |
| `manage_subagents_schema.txt` | `list`/`list_peers`/`kill`/`kill_all` |
| `swarm_worker_prompt.txt` | cheap coding worker description |
| `critic_subswarms.txt` | critic-subswarm coordinator |
| `autonomous_task_spec.txt` | `SESSION SHAPE: AUTONOMOUS TASK SPEC` |
| `monitor_config_textproto.txt` | **embedded `MonitorsConfig` textproto** (agy_tool_safety etc., checksum `sha256:7af1ab4f…`) |
