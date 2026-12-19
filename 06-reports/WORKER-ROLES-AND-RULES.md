# Jet Ski — Worker roles, authority and operating rules

**Research date:** 2026-12-17 · **Scope:** installed Antigravity 2.41.1 (216,971,168 bytes), archived 2.32.1 reverse-engineering evidence, and the current hand-written Jet Ski reconstitution in this repository.

## Executive conclusion

Jet Ski has no single flat job-role enum which determines what an agent can do. There are several overlapping concepts:

1. **Conversation identity and lineage** (who the agent is, who dispatched it, its conversation and lifetime).
2. **Native swarm membership** (coordinator versus worker, with an adder/creator relationship used for management authority).
3. **Task/archetype** (what work it is supposed to perform: author, verifier, reviewer, critic, etc., often combined).
4. **Tool/preset capability** (what it is actually allowed to invoke).
5. **Workflow or pipeline assignment** (which stage, node, gate or partition it owns).

The distinction is essential for ABB integration. A board actor's access grant, its conversation ID, and its worker's job description are not interchangeable. The native swarm is a long-lived conversation network; Teamwork is a family of structured orchestration patterns; generic subagents are parent/child conversations; the reconstitution additionally introduced pull-based remote tasks.

### Evidence conventions

- **P** = directly recovered prompt or tool-description rule. Normative instruction, not proof of runtime enforcement.
- **B** = original binary string/schema or archived function/disassembly evidence; confirms an implementation surface or explicit rejection, not exhaustive runtime testing.
- **R** = current reconstituted Go implementation (not Google's original implementation).
- **I** = analytical inference or recommendation.

The original binary is not executed for this research. No swarm was started. Original prompt variants coexist in the same binary; do not infer that any specific variant is enabled. The [machine-readable evidence index](worker-roles/evidence-2.41.1.json) records a SHA-256 and physical file offsets. Reproduce with `python3 06-reports/worker-roles/extract_evidence.py`. Archived symbols/disassembly may describe an older build. All current-binary offsets below are physical bytes, not virtual Go addresses.

## 1. Native swarm: the board membership and authority model

![Native swarm role and communication graph](worker-roles/native-swarm.svg)

The installed binary contains three coordinator prompt variants (at 0x41d229a, 0x41d746c, 0x41dc809). The common principle is that the coordinator owns the outcome and communicates with the human; workers communicate over a common board and can collaborate peer-to-peer. The graph is a role topology, not a captured live roster.

| Role | Responsibilities | Restrictions / outputs | Evidence |
|---|---|---|---|
| Coordinator | Size and partition work, assign ownership, provide complete briefs, judge and integrate results, respond to human, manage roster and channels. | One coordinator per swarm; sole title authority; can manage any worker. One variant forbids technical work; another permits small sequential work outside workers' owned files. | P/B: 0x41d229a, 0x41d746c, archived `ValidateCoordinator` |
| Author / task worker | Execute its scoped task, test results, own specified paths, report actionable completion, add helpers if useful. | No overlapping edits; do not invent work; report to the next peer or assigner, not the human; default to waiting once done. | P: worker prompt near 0x40a04b4 |
| Investigator | Independently resolve a blocking question, unfamiliar interface or failed test. | Provide evidence instead of guessing; can run concurrently with author. Not a separate board privilege. | P: 0x40a0067 onward |
| Verifier | Independently test/inspect another worker's output, report concrete issues to its author. | Reports defects; author fixes. Avoid two workers editing the same file. One coordinator variant recommends one verifier per 2–4 workers; other variants are less prescriptive. | P: 0x41d4a00, 0x41d9f40 |
| Helper | Worker added by another worker to handle an independent slice, verification or investigation. | Reports to its adder by name; adder remains responsible for reviewing and integrating. A helper is a relationship, not a new member-class enum. | P: 0x40a0784, 0x41d66d4 |
| Narrator | Read accumulated board messages and maintain user-facing Overview. Conditional on `swarm_narrator` skill. | **Never post**, assign work, answer other workers, change code or run builds. Owns `swarm_view/view.json`, `prefs.md`, optional user-requested `view.html` and preference defaults. Atomic writes, cursor-based updates only for changes. Not ordinary idle capacity. | P: 0x40e6c00 |
| Stall monitor | Detect all-live-members-idle/stopped while unfinished; inspect missed mentions and unread posts. Conditional on `swarm_monitor` skill. | Daemon timer every 3 minutes; at most one targeted stall notice per tick, no broadcast, no code/test/review/user reply. Do not declare a stall if someone is working. Not ordinary idle capacity. | P: 0x403aa00 |
| Submit-shepherd | Appears in peer-to-peer review/handoff examples. | Full independent archetype/rules not established here; do not assume extra authority. | P: 0x41d54a1 region |

### 1.1 Authority matrix

| Operation | Coordinator | Worker | Narrator / monitor |
|---|---|---|---|
| Start new swarm | Yes | No (original rejection text) | No, prompt-restricted |
| Add worker / helper | Any scoped worker | Own helper | Not part of duties |
| Kill worker | Any worker, not self-coordinator | Only worker it added | Not part of duties |
| Change model | Self or any worker | Self / own helper | Not part of duties |
| Change title | Yes | No | No |
| Move subscriptions | Any worker | Self / own helpers | Observe all channels |
| Post and read | Yes | Yes | Narrator reads only; monitor targeted stall posts only |
| Direct human dialogue | Yes | No (prompt) | No; narrator provides UI artifacts |

**Critical:** P rules above are corroborated by original error strings such as `only the coordinator may do this` (0x3d7a131), `worker %q is mid-turn` (0x3e42af3), and the explicit helper-management tool description at 0x3e95890. The archived full disassembly contains `ValidateKill`, `ValidateSetMemberModel`, `ValidateChannelOp`, `workerSwarm` and `refuseCoordinatorTarget` in `05-disassembly/full/02-jetski-cortex.s` (see evidence appendix). Narrator and monitor tool abstinence is a behavioral instruction: do not assume separate server-restricted grants.

**Native swarm kill is non-cascading.** An adder's killed helpers keep running unless explicitly killed too. Workers should retire their helpers before finishing; the coordinator cleans up orphans. Compare this with generic subagent tree kill (§3), which *does* cascade. The current binary explicitly contains both concepts. This is not a contradiction if they are separate lifecycle APIs.

### 1.2 Dispatch, messaging and liveness rules (P)

- **Briefing**: normal worker starts fresh; it does not inherit the user's conversation or coordinator analysis. Brief contains task, owned and forbidden paths, interface, context, completion and tests. Brief is recorded publicly on board. Explicit `fork` may copy a member's conversation history.
- **Identity**: short unique lowercase job names, not anonymous numbered agents; `all` and `coordinator` reserved. Explicit group `n` or `tasks` yields named copies with prefix addressing or individual addressing. A killed name is not reused.
- **Assignment**: already-assigned worker starts immediately; claim unassigned work before starting to avoid duplicate work. No greetings/ack-only messages; post results, not mere status.
- **Wakeup**: `@name`, `@prefix` and `@all` are interrupts, not CCs. Only name whoever must act next. Completion is `@recipient [done] <evidence>`; coordinator is named only for final deliverables, blockers or decisions, or when no next peer exists.
- **Channels** (when enabled): all in main, area subscribers see their channels, coordinator/narrator/monitor see all. Direct mentions cross channels. `@#channel` wakes a subscribed area; `@all` only genuinely shared events. On subscribe, history is not automatically replayed; read explicitly.
- **Wait instead of poll**: `swarm_wait(since=last sequence actually read)`, not board head. Mentions-only defaults true; false for available workers scanning for work. New workers start at current head after receiving their brief. Enter wait after result; new assignment can reuse a waiting or stopped conversation.
- **Workspace**: inherit shared working copy by default; concurrent authors use share (separate working copy) or branch (isolated clone). Readers/verifiers inherit. Land work before kill because isolated workspace is deleted. Push remote only if user asks.
- **Model**: parent's model by default unless tool configuration supplies designated models or user specifies another. Change on quota/capacity failure or user request, while waiting, keeping conversation rather than dropping it.
- **Capacity**: native tool description has interpolated live limit (%d), counting idle workers but excluding coordinator, at 0x3eb2072. No numeric native runtime cap inferred from this placeholder.
- **Narrator/monitor**: conditional roles, do not assign them ordinary work. UI feedback is sent through coordinator to narrator; stall monitor wakes independently. One coordinator variant requires monitor only for ≥2 task workers or user request, whereas other variants say always when skill exists.

### 1.3 Native swarm reported state vs task completion

| Native state | Interpretation |
|---|---|
| waiting | Parked on board; reusable identity. |
| working | In a turn/tool/model wait. Posts are seen when it finishes. |
| stopped | Not loaded, e.g. restart; a named post can revive it. |
| killed | Permanent; new name/conversation required for replacement. |

A `[done]` result finishes the **assignment**, not the worker. A parked worker may accept new work. A killed worker's identity is not a transferable task. This lifecycle is deliberately different from legacy Teamwork one-shot handoff/retirement prompts.

## 2. Teamwork: task archetypes, not board privilege

![Teamwork orchestration graph](worker-roles/teamwork.svg)

### 2.1 Explicit composable role declarations

A scan of 2.41.1 identified 17 compiled declarations of the form “You are a Teamwork agent with roles…” and **15 distinct role labels** across them (see evidence JSON). This count is for that exact declaration format, not the entire agent catalog.

| Role label | Responsibility and constraint |
|---|---|
| implementer | Modify code against original request, verify real behavior; no test-specific shortcuts, weakened tests or fake evidence. |
| qa | Fix defects only, not features. |
| reviewer | Objectively verify claims and issue verdict; integrity violation demands changes even if tests pass. |
| critic | Adversarially stress-test assumptions; find failure modes and counterexamples. |
| specialist | Use externally specified methodology/skill, not invented expertise. |
| auditor | Independent forensic checks and independent test execution. |
| victory_verifier | Validate claimed overall completion using the victory-audit procedure. |
| orchestrator | Assess complexity, plan topology, dispatch, manage and synthesize. |
| successor | Persist state, spawn replacement and exit when succession policy fires. |
| user_liaison | Track user's request/context and maintain briefing; human I/O separate. |
| human_reporter | Present outcomes and evidence to humans; relay feedback. |
| sentinel_reporter | Concise status reporting; no structured feedback collection. |
| dispatcher | Minimal spawn/dispatch capability, not full lifecycle management. |
| interview_host | Interview user and relay interviewer's clarification requests where needed. |
| task_router | Choose appropriate workflow route. |

Observed combinations include implementer+qa, reviewer+qa, critic+specialist, reviewer+critic, reviewer+critic+specialist, implementer+qa+specialist, specialist+qa, critic+specialist+auditor, critic+specialist+auditor+victory_verifier, sentinel's five labels, orchestrator+liaison+reporter(+successor), and orchestrator+successor. These are compositions of responsibilities, not 17 unique permissions. See offsets 0x4007ea0–0x43d2c3a, plus the archived `teamwork_roles.txt`.

### 2.2 Named archetypes and specialist workflows

The following names are recovered from prompt references and descriptions, not a proven live allowlist. Similar names do not prove identical prompts or permissions. Prefix `teamwork_` omitted in table where convenient.

| Family | Archetypes / assignments | Distinct rules and artifacts |
|---|---|---|
| User-facing entry | Sentinel; interviewer; clarifier | Interview, route, accept guidance; delegate execution rather than perform it. |
| Orchestration | orchestrator, legacy_orchestrator, swe, sub_orch | Split and dispatch; enforce exact counts when specified; collect and judge evidence. |
| Pipeline | pipeline, pipeline_conductor, pipeline_updater, orchestrator, critic_orchestrator | Conductor coordinates stages; updater owns pipeline progress; stage orchestrator owns its swarm and stage artifact. |
| SWE | spec_miner, spec_reviewer, implementer, test_writer, reviewer, challenger | Independent spec approval, scoped implementation, black-box acceptance tests, canonical build/test and independent review gates. |
| Integrity | auditor, victory_auditor, document_victory_auditor, optimizer_victory_auditor | Route-specific completion/integrity audits; not equivalent to implementation author. |
| Research / manuscript | document, analyst, worker, synthesizer, curator | Analyze candidate reviews; independent candidate aggregation and cross-section synthesis; curator coordinates critic subswarms. |
| Proof / math | proof, layer, explorer, explore_merger, explore_falser, judge, gate_merger, outliner, solver, solve_merger, solve_falser, writer, write_merger, verifier, verify_merger, referee, patcher, replanner | Explore strategy, falsify, gate, decompose, solve, independently audit, merge/verify/revise; layer orchestrates nodes, never judges mathematical merit. |
| Formal Lean | lean, planner, worker, reviewer, verifier, formalizer, formalization_reviewer | LEMMA work roles: blueprint, prove/disprove, decomposition review, formalize/check. Explicit Lean verification request and preflight required in this build. |
| Optimization | optimizer, evaluator, critic, analyst | Runnable-metric campaign; branch-based candidates, independent measurement and integrity audit; not a generic improvement request. |
| Dependency / workflow utilities | dependency, ingestor, bootstrapper, follower | Names are present in recovered strings; detailed individual capability contracts not established. |

Source: installed binary route table 0x42ef679, SWE loop 0x4064f00, proof leaf templates 0x417f8bf, LEMMA dispatch near 0x4341d2b, role declarations index, existing `SWARM-SCALE-AND-HIERARCHY.md`. This is a high-confidence functional inventory where responsibilities are corroborated; utility names are lower confidence and not included as graph permission nodes. Do not treat arbitrary string occurrences as registered archetypes.

### 2.3 SWE gate graph: more than “workers and a lead”

P, current binary 0x4064f00 (SWE Team Loop):

1. Preserve original request. Spec miner writes SPEC; fresh spec reviewer independently audits it against the request and repository, without changing it; miner revises only actionable gaps.
2. Implement disjoint-file milestones in parallel, overlapping ones serially; test writer constructs independent black-box acceptance tests.
3. Confirm integration/build. Run Gate 1 (canonical tests in GATE_RESULT.md) alongside Gate 2 (reviewers and challenger shards). The recovered formula is ceil(reviewed code KB / 500) reviewers; ceil(reviewers × 0.5), minimum 1, challengers. Sequence heavy benchmarks to avoid contention.
4. Route fixes to owning specialists. Encode reproducible bugs as regressions. Both gates must pass on the same final tree; repeat after edits. Independent audit where sentinel route requires it.

The author is not the final certifier. There is a concrete separation between creation, independent validation, defect attack and final acceptance.

### 2.4 Handoff, limits and lifecycle variants

| Rule | Scope and evidence |
|---|---|
| Spawn exact count if prescribed | Archived Teamwork spec; otherwise dynamic by independent tasks, capability gap, review, adversarial need, stall or successor. |
| 128 direct agents | Teamwork prompt limit counts completed spawns, excludes descendants; not proof of a global runtime cap. |
| Orchestrator-only spawning | Teamwork policy text, current 0x432d0c3; does not apply to native swarm helpers. |
| One state folder per agent, coordination only | Handoff template; work products stay in workspace, state under per-run scratch; pass absolute state folders. |
| Completion retirement | Legacy handoff policy says never reuse after handoff. Current SWE loop instead explicitly reuses appropriate spec/test/implementer/reviewer sessions via send_message (0x4064aed); native swarm also reuses waiting workers. Scope by template, never universal. |
| Handoff | Hard complete, soft transfer, partial interruption. Record status, evidence, exact verification instructions and remaining work. |
| Succession | Archived Teamwork 16 spawn counters (exact text not located in the installed binary); current variant has threshold ≥32 **and** all children completed (around 0x4148bf7). Do not apply one global successor threshold. |
| Layer partition | Archived report gives 32 nodes; current proof variant at 0x417d19f says partition above 16 and keep at most 16 nodes plus falsers active at once. These are stage-specific prompt limits, not measured global depth. |
| Fault tolerance | Ask stuck agent for status; replace from progress, then degrade/escalate if unsuccessful. User-facing role owns escalation. |

## 3. Generic subagents and workflow execution

Generic invoke_subagent is a separate mechanism from native swarm's add/kill. The archived schema requires Role (2–5 word description), nonempty SystemPrompt, optional named model or inherit, workspace inherit/branch/share. Parent/child IDs and user-visible role labels are independently represented.

`manage_subagents` lists direct children or siblings, and kill targets a conversation and descendants; `send_message` targets parent/child/peer or @children. Generic lifecycle: running, idle, waiting_for_input, waiting_for_dependents, waiting_for_message, canceling, errored, unspecified. Killed is terminal bookkeeping separate from that state enum. P/B: archived `subagent_*_schema.md`, `manage_subagents_schema.md`, `05-disassembly/*MarkKilled.s`.

Built-in capability agents: browser (including auto-invoke/milestone hook), computer, image-generator, Owl, Teamwork. Their availability depends on configuration and allowed-subagent logic, not board membership. Archived symbols `agents.CalculateAllowedSubagents`, `BrowserAgentWithConfig`, `ComputerAgent`, `ImageGeneratorAgent`, `IsReservedOrBuiltin` and report AGENT-SPAWN-PREDICTION §9. Detailed Owl duties not recovered here.

Workflow scripts can use the same LocalAgentManager to create/run/kill/revive conversations; archived symbols include runworkflow.createWorkflowAgent, runRegisteredAgent, startMultiUseAgent, multiUseAgents.kill and resolveWorkflowAgentManager. A workflow stage can be reentrant/reusable; this is not evidence of a native swarm membership role.

## 4. What the reconstitution actually implements (R)

| Area | Existing Go behavior | Divergence or missing role rule |
|---|---|---|
| Subagent identity | `Spec.Role` free-text 2–5 words; ID, ParentID, model, workspace, state, killed, optional TaskID. | Does not encode role capabilities or Teamwork archetypes. |
| Spawn | `Hub.Spawn` validates spec and len(agents) <128; Manager checks admin multiagent disable. | Hub is flat, cap not explicitly per parent; SpawnPolicy is a constant, not authorization. |
| Native membership | Board Member Name, Role, Model, State, Killed, HomeChannel, Channels, ReadHead; one coordinator, duplicate names rejected. | No dedicated creator/adder authority field or native per-role management API. |
| Board posting | Known sender, known kind, not killed; 60/min global memory-board limiter. | Memory backend does not enforce channel membership when posting; read uses home channel only, unlike recovered native multi-channel view. No narrator/monitor restrictions. |
| Generic kill | Hub.Kill marks descendants; MarkKilled mirrors requested ID to board; kill_all marks hub. | Descendant board revocation not performed for every victim in this path; native non-cascade distinction not modeled as separate operation. |
| Peer listing | Manager list / list_peers return hub.List(""). | Not scoped to requester's direct children/sibling parent in this implementation. |
| Remote members | ABB actor/key retained across restart; label-filtered claim; lease/fence, notes, done/release/block, wait on events, stop on revoked access. | Board actor is independent of subagent conversation ID. All dispatches carry generic jetski/subagent labels; no role-aware matcher. Role/model/workspace describe mission prompt, not verified remote capability. |
| Task continuity | Notes, claim/release, lease renewal; third failure within one member blocks; local failure counters. | Runner receives only ID/title/body, not note history from ClaimedTask; does not guarantee resuming exact conversation or work rather than re-executing. |
| Teamwork | Spawn and state primitives, generic plan-execute. | Role-specific templates, gates, sentinel routing and native narrator/monitor not reconstituted as executable management contracts. |

Paths: `13-reconstituted/cortex/subagents/subagents.go` (Spec/Hub), `cortex/manager.go` (InvokeSubagent/ManageSubagents/remoteMission), `cortex/core/native_swarm/board/board.go` (Member/Store/Post/Read), `cortex/core/native_swarm/member/member.go` (Run/work/settleFailure), `board/abbstore` (network board). This is a static code review, not a report of regression-test failures. No behavior was modified.

## 5. Implications for the Jet Ski / ABB design (I — recommendation)

Keep three explicit relationships rather than putting all semantics on a job-title string:

| Entity / relationship | Owns |
|---|---|
| Agent conversation | Stable conversation identity, model/config reference, role/archetype, parent lineage, trajectory, per-turn state and killed marker. |
| Swarm membership | Board ID, member/actor ID, conversation binding, adder ID, coordinator marker, channels/cursors, membership state and management grants. |
| Work assignment (optional transferable item) | Task ID, owner/assignee conversation, requirements, attempt/fence, status, evidence/notes, continuation reference. |

A task is not an agent. It can be transferred to a new conversation on crash without transferring the previous identity or permissions. A conversation can perform several assignments over time. A verifier should be distinguishable from the author even if both use the same model. Use explicit runtime permissions for operations that matter (e.g. killing another actor), and use role instructions for qualitative behavior (e.g. critical thinking). To actually resume rather than rerun, a transferable item needs a resolvable checkpoint or prior trajectory reference plus persisted work artifacts; the existence of a lease alone proves neither.

Do not replicate Google's Spanner schema merely because it existed. Preserve the logical semantics and explicitly separate native worker kill (non-cascade) from generic conversation-tree kill (cascade). No schema redesign is proposed as a completed change.

## Appendix: evidence and reproducibility

- [Current binary anchor offsets and role declarations](worker-roles/evidence-2.41.1.json); [extractor](worker-roles/extract_evidence.py). Source binary SHA-256 `452444bbb69646c8afea31e730710369c42be481ed10c4d7586c2ee8a0fab20e`.
- Archived 2.32.1: `01-go-symbol-recovery/go_functions.txt`; `05-disassembly/full/02-jetski-cortex.s` function headings ValidateChannelOp (line 856468), ValidateKill (858488), ValidateSetMemberModel (858694), workerSwarm (891895), refuseCoordinatorTarget (900963). Function existence confirmed; the current binary's exact control branches are not reconstructed here.
- Archived `10-prompt-templates/teamwork_roles.txt`, `when_to_spawn_table.txt`, `handoff_protocol.md`, `succession.md`, `subagent_role_schema.md`, `subagent_state_schema.md`, `manage_subagents_schema.md`.
- Existing reports: `AGENT-SPAWN-PREDICTION.md`, `SWARM-SCALE-AND-HIERARCHY.md`, `BOARD-WIRING-AND-ABB.md`. Their limits/lifecycle summaries should be read in light of the version and API distinctions above.
- Graph sources: [native-swarm.dot](worker-roles/native-swarm.dot), [teamwork.dot](worker-roles/teamwork.dot). Regenerate using `dot -Tsvg source.dot -o output.svg` or `dot -Tpng -Gdpi=140 source.dot -o output.png`.

**Limitations:** Static observation of compiled prompts does not prove configuration enablement, actual behavior, or security enforcement. The exact active variant selection, numerical native live-worker limit, exhaustive built-in archetype registration, every specialist's prompt contract, and individual management authorization control branches remain open research areas. These graphs summarize roles and relationships, not a deployed swarm or a claim that every role runs simultaneously.
