# Swarm skill & extensions — scale, coordinators, and layering

Answers: *how large can it go?* · *how many coordinators?* · *does it spawn
higher-level coordinators over lower ones?* · *where is the bee?*

All quotes are verbatim from `language_server` (the prompt templates and the
embedded swarm-board UI).

---

## 1. Where the bee is

`hive.js` is not in `app.asar`. Its path is embedded in the binary:

```
assets/shared/plugins/swarm/sidecars/swarm_board/hive.js
```

i.e. the swarm board UI is a **plugin sidecar web app**. Its HTML loads
`<script src="/hive.js">` and `/app.js`, and the page body has
`data-testid="swarm-empty-body"` with *"Watching for a swarm"*.

The bee is a **CSS class on member chips**, in `hive.js`:

```js
/* ---------- Shared bee badges, compact ring, Running card, and Done disclosure ---------- */
return `<span class="o2-wchip bee" title="@${esc(n)}">${spriteTag(n, st)}<span>${esc(n)}</span></span>`;
/* ---------- Members view: Board-style separated rows with Bees tiles ---------- */
const cls = `o2-mrow bees ${st} ${hasIssue?'issue':''} ${x.killed?'retired':''} ${isCoord?'coord':''}`;
state.style = 'bees';
```

The **onboarding view draws the topology literally** — one coordinator bee plus
N worker bees:

```js
${bee('coordinator', 'o2-onb-q', 'left:24px;top:56px')}
${ws.map((n,i)=>bee(n, `o2-onb-w s${i}`, `left:236px;top:${Y[i]-22}px`)).join('')}
```

`window.SwarmHive.leadName` names the lead; killed members get class `retired`;
a member mid-run is `working`, finished is `landed`. So the bee icon **is** the
member, and the hive **is** the swarm — which is why the icon set helps read the
structure.

---

## 2. How large can it go?

### 2.1 Swarm size profiles (verbatim table)

From the `mathematics` pipeline template:

| Profile | Primary stages | Auxiliary stages | Max Loops |
|---|---|---|---|
| **small** | small (3 lanes, 3 calls) | minimal (1 lane, 1 call) | 2 |
| **medium** | medium (5 lanes, 15 calls) | small (3 lanes, 3 calls) | 3 |
| **large** | large (9 lanes, 45 calls) | medium (5 lanes, 15 calls) | 5 |

> "Also include the **size profile** (small, medium, or large) … Default profile: **medium**."

And the size ladder the Swarm Orchestrator resolves to:

> - **Minimal Swarm (1 parallel lane, 1 total call)** …
> - **Small Swarm (3 parallel lanes, 3 total calls)** …
> - **Medium Swarm (5 parallel lanes, 15 total calls)** …
> - **Large Swarm (9 lanes, 45 calls)** (per the profile table)

Stages carry a tier — **primary** (`generate`, `critic`, `verify`, `revise`) or
**auxiliary** (`referee`, `improve`, `ref_check`) — and the profile sizes the two
tiers differently.

### 2.2 Hard caps that bound the ceiling

| Bound | Value | Source |
|---|---|---|
| Agents per orchestrator | **128** | *"Maximum agent limit (`128`) has been reached"*; *"Agents your subagents spawn don't count."* |
| Nodes per orchestrator before **mandatory** re-partition | **32** | see §3 |
| Subagents per `invoke_subagent` call | **16** | *"in batches of at most 16 per `invoke_subagent` call"* |
| Succession trigger | **16** spawns | *"Spawn count: [N] / 16"* |
| Workflow budget | `max_tokens`, `max_agents`, `max_seconds` | `with_budget(...)` → `BudgetExceeded` |
| Tournament tree | `[32, 16, 8, 5, 1]` | mandatory level-by-level contraction |

**Dispatch discipline** (verbatim):
> "Dispatch your assigned nodes in batches of at most 16 per `invoke_subagent`
> call. Dispatch all batches immediately back-to-back without waiting for any
> batch to complete — head-of-line blocking on one slow node otherwise stalls
> the whole level. … **No serial waiting**: NEVER wait for batch K to finish
> before dispatching batch K+1."

Worked example the prompt itself gives: *"32 leaf agents → 2 calls of 16,
dispatched back-to-back; 48 leaf agents → 3 calls of 16, dispatched back-to-back."*

---

## 3. Yes — it spawns higher-level coordinators, recursively

This is explicit, not inference. The `teamwork_layer` archetype description:

> "Manages one level of a tournament tree (or a partition of one level). Invokes
> that level's subagents, collects results, and writes output files. **Recursively
> partitions into sub-layer orchestrators when the assigned workload exceeds
> capacity.** Executes protocol only — never evaluates mathematical quality."

And the normative rule:

> ## Recursive Partitioning
> When your assigned `num_nodes` exceeds 32, you MUST partition the work:
> 1. Compute the number of partitions as `ceil(num_nodes / 32)`. Each partition
>    contains at most 32 nodes. For example, **128 nodes → 4 partitions of 32**;
>    64 nodes → 2 partitions of 32; 48 nodes → 2 partitions (32 + 16).
> 2. Invoke one **sub-layer orchestrator** (same `teamwork_layer` archetype) for
>    each partition. You MUST pass a `node_offset` parameter to each …
> 3. Each sub-layer orchestrator receives its partition range and writes its
>    partition's results to a sub-file
>    (e.g. `.agents/teamwork/phase_X_level_00_partition_00_results.json`).
> 4. After all sub-layer orchestrators complete, write a lightweight **manifest
>    file** … Do NOT merge or concatenate the partition files …
> 5. **Sub-layer orchestrators may recursively partition further if their
>    partition is still too large.**

So depth is **unbounded in principle**: a sub-layer orchestrator with a partition
over 32 spawns more sub-layer orchestrators. In practice the recursion stops when
a partition is ≤32 nodes, and is additionally bounded by the 128-agent cap, the
16-per-call batching, and `with_budget`.

There is one deliberate **anti-layering** rule, scoped to refinement loops only:

> ## Rule 6 — Do not delegate the loop
> Run the refinement loop yourself. Do NOT spawn a sub-orchestrator to run it on
> your behalf. **Every additional orchestration layer moves the agent doing the
> real work further from the user's actual words, which costs accuracy.**
> This does not apply to self-succession under `succession_protocol` …

---

## 4. How many coordinators

Four distinct coordinator roles, plus two recursive kinds:

```mermaid
flowchart TD
  U["User"] --> S["Sentinel"]
  S --> PC["Pipeline Conductor<br/>teamwork_pipeline_conductor<br/><i>1 per pipeline</i>"]
  PC --> PBU["Pipeline Blackboard Updater<br/>teamwork_pipeline_updater<br/><i>1 per pipeline</i>"]
  PC --> SO["Swarm Orchestrator<br/>teamwork_orchestrator /<br/>teamwork_critic_orchestrator<br/><i>1 per stage</i>"]
  SO --> LO["teamwork_layer<br/>sub-layer orchestrator<br/><i>ceil(num_nodes/32) per level</i>"]
  LO -->|recursive partition<br/>if partition > 32| LO2["sub-layer orchestrator"]
  LO --> W["leaf agents<br/>explorer / solver / outliner /<br/>judge / referee / patcher / replanner"]
  LO2 --> W
  SO --> SYN["synthesizer / aggregator<br/>+ falser agents"]
  PC -. "when an item is too large" .-> SUB["sub_orch"]
```

| Role | Archetype | Count |
|---|---|---|
| Sentinel | — | 1 (top) |
| Pipeline Conductor | `teamwork_pipeline_conductor` | **1 per pipeline**; *"You are NOT a Swarm Orchestrator yourself"* |
| Pipeline Blackboard Updater | `teamwork_pipeline_updater` | 1 per pipeline |
| Swarm Orchestrator | `teamwork_orchestrator` (or `teamwork_critic_orchestrator`) | **1 per stage**; *"Each stage is a full swarm"* |
| Sub-layer orchestrator | `teamwork_layer` | `ceil(num_nodes / 32)` per partitioned level, recursive |
| Sub-orchestrator | `sub_orch` | on demand — *"when an item is too large, spawn a sub-orchestrator for it"* |
| Leaf workers | `teamwork_explorer`, `_solver`, `_outliner`, `_judge`, `_referee`, `_patcher`, `_replanner` | the swarm lanes |
| Falsers | per-node | interleaved, one per node |

Coordination model, verbatim:
> **"Controlled coordination between stages. Chaotic stigmergy within each stage."**

Stage artifacts pass between stages as `stage_artifact_<stage_name>_<task_name>.md`;
each stage's blackboard is `.swarm_blackboard_<stage_name>_<task_name>.md`;
pipeline progress is `.pipeline_progress_<task_name>.md`. State folders:
`.agents/teamwork/<type>_<milestone/round>[_<N>][_gen<N>]/` where `<type>` may be
`teamwork_explorer`/`worker`/`reviewer`/`challenger`/`sub_orch`.

---

## 5. Worked example of maximum size

`large` profile, a `primary` stage: **9 lanes** in a single Swarm Orchestrator.
But if the work is a tournament level with 128 nodes:

```
Swarm Orchestrator (level)            128 nodes assigned
└─ sub-layer orchestrator × 4          ceil(128/32) = 4 partitions of 32
   └─ each dispatches 32 leaves       in 2 invoke_subagent calls of 16
```
= 1 + 4 coordinators + 128 leaves = **133 agents**, and the 128 cap is counted
per orchestrator so grandchildren are excluded from the parent's count.

Recursive case: a partition of 32 is fine; a partition of 64 (if `num_nodes` were
256) would itself split into 2 more sub-layer orchestrators. **Depth is not
hard-coded.**

---

## 6. What this means for IT

- **Unbounded depth in principle, budgeted in practice.** `with_budget(max_tokens,
  max_agents, max_seconds)` is the real ceiling; without a budget a large
  tournament can fan out recursively.
- **128 per orchestrator is not a global cap** — it is per-orchestrator, and
  grandchildren don't count toward the parent. Total concurrent agents across a
  tree can exceed 128.
- **Coordinators are cheap and recursive.** `teamwork_layer` spawns
  `teamwork_layer` children.
- **Multi-host**: the board can be cloud Spanner (see GAP-AUDIT §2.2), so a swarm
  can span machines.
- **Control surface to disable all of it:** `admincontrols.disableNativeSwarm`,
  `config.nativeSwarmEnabled`, `prodvariants.ProdNoSubagents`, and
  `TeamworkSubagentEnabled`.
