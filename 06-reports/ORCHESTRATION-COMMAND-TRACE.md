# Jet Ski — /teamwork vs /swarm vs /run-workflow

Research: December 17, 2026. Target: installed Antigravity 2.41.1, binary SHA-256 `452444bbb69646c8afea31e730710369c42be481ed10c4d7586c2ee8a0fab20e`. This supplements [Worker roles and rules](WORKER-ROLES-AND-RULES.md). All new binary observations are read-only, static; no workflow was executed.

## Verdict

**Three orchestration mechanisms, not three independent agent execution engines.** Teamwork delegates through generic subagent handlers; Native Swarm creates conversations with a board-aware worker configuration; dynamic workflows create single- or multi-turn main-agent conversations under a Python controller. All three creation paths dispatch through the shared AgentManager interface. Their coordination and lifetime semantics differ. The strongest distinction is what drives the next action: model-controlled dispatch, board mentions, or program control flow.

![Three orchestration paths](orchestration-trace/orchestration.svg)

The prior role report's two groupings were not merely different job titles. The original binary maintains different orchestration entry points and state machines. We now also identify a third, programmatic mechanism.

## 1. Command registration (new current-build evidence)

The existing repository's `extract_jetski.py` reported that current pclntab recovery was broken. However, the existing `extract_symbols.py` already handles the leading zero/padding header field correctly. It recovered all **217,223** entries declared by the installed binary. Its first function, entry offset, name, and table range validate.

The system command list is a static slice of 14 registration pointers at virtual address 0x10cc67970. The `GetSystemSlashCommands` code at 0x1029e6f20 loads this slice (ADRP/ADD at 0x1029e6f44–48). The build-specific extractor walks the registration and definition pointers, retrieving names and descriptions from Go string pairs.

| User entry | Command registration | What it introduces |
|---|---|---|
| `/teamwork` | System command. Definition 0x10ccb4c30; registration 0x10ccaed40; callback 0x1029e8c30. Callback calls `hasBuiltinAgents` at 0x1029e8c64 with string teamwork. | Named built-in teamwork agent family and user-facing routing. |
| `/swarm` | Bundled skill frontmatter declares name swarm (file offsets 0x41d205d, 0x41d722f, 0x41dc5cc). Not in static system command table. | Coordinator instructions plus native board management tools. |
| `/run-workflow` | Bundled skill declares name run-workflow at file offset 0x40c925e. Not in static system command table. | Instructions for the Python execution tool `run_workflow`. |

Backend.getAllSlashCommands → GetSystemSlashCommandsDefinitions (BL 0x10337e7d4), and its closure → GetSkillSlashCommands (0x10339aba4), GetWorkflowSlashCommands (0x10339ab8c). This explains how the exposed slash-command surface can include different entry types. The static table confirms Teamwork's availability predicate, not the invocation handler itself. Exact active skill and preset enablement remain runtime-dependent.

**Do not confuse the skill `/run-workflow` with an individual saved workflow slash command or a legacy Markdown workflow.** The skill teaches dynamic Python orchestration, and a separate mechanism enumerates saved workflows.

## 2. Teamwork path

### Registry and execution

`agents.TeamworkAgentWithConfig` (0x10233e9c0) calls the model-tier default selector and `teamworkAgentWithConfig` at 0x10233e9dc. That adapter calls `RootAgentWithDefaultTier` (0x1023323e0), which calls `indexByName` and `buildAgentItemWithDefaultTier`. `indexByName` calls `AllAgents` at 0x102332488. The current binary contains separate initialization packages for colosseum_simplify, document_review, duo_discover, external, swe_light, swe_team, and teamwork itself.

The command/prompt-directed bridge is distinct from a direct machine call: the root routes work and instructs the model to use generic `invoke_subagent`. The role report provides per-role and route evidence. The generic handler has these direct BL edges:

| Call site | Source → target |
|---|---|
| 0x10355e3c8 | InvokeSubagentHandler.Handle → findAgentByName |
| 0x10355e824 | Handle → launchSubagent |
| 0x10355ec4c / 68 | launchSubagent → inheritedCascadeConfig / foldCascadeConfigIntoAgent |
| 0x10355ed48 | launchSubagent → resolveWorkspaceURIs |
| 0x10355eee4 | launchSubagent → indirect CreateAgent slot (see §5) |
| 0x10355ef54 | launchSubagent → artifacts.GetTranscriptPath |
| 0x10355f270 | launchSubagent → messages.Client.Send |

### Coordination and persistence

Generic subagent lineage is represented by the ProtoStoreSubagentHub. Current server startup calls `NewFileSubagentHub` at 0x1036d6ea8; that constructor calls `protostore.NewFileStore` at 0x1015dc130. Hub methods Add, List, MarkKilled, Fork, Prune, DeleteConversation survive in the current binary. This supports persisted generic lineage rather than a board-roster dependency.

`SendMessageSubHandler.Handle` dispatches to `Sender.ResolveRecipients` (0x1035774d8) and `Sender.Send` (0x10357762c). Sender.Send calls the separate conversation message client at 0x10284dd58. The message client supports Send, Receive, Read, ListUndelivered, MarkRead and Subscribe. The message protocol targets conversations; not evidence of native board membership.

Teamwork also prescribes file-based handoffs and workflow blackboards (SPEC, GATE_RESULT, progress, handoff, pipeline-stage artifacts). These are task coordination documents, **not** the Native Swarm Board Store.

### Lifecycle

Generic subagent kill semantics cascade through descendants (schema/archived evidence); particular Teamwork templates treat final handoff as retirement or permit reuse in SWE loops. These are not native swarm's permanent named-member roster semantics. Exact current generic kill interface paths appear in the call JSON; a full dynamic termination test has not been performed.

## 3. Native Swarm path

Bundled /swarm skill activates coordinator behavior. `manageSwarmTool.Execute` at 0x10280d5a0 dispatches directly to add, kill, join, setModel, title, models, status, and channelAction.

### Worker creation

| Call site | Source → target |
|---|---|
| 0x10280fe0c / 38 | add → ensureSwarm / workerSwarm |
| 0x102813acc | ensureSwarm → board.CheckLiveWorkerCap |
| 0x102813ae4 | ensureSwarm → chooseBackend |
| 0x102813b84 | ensureSwarm → Registry.Create |
| 0x102813c4c | ensureSwarm → bind |
| 0x102810238 | add → workerItem |
| 0x10281024c | add → inheritParentConfig |
| 0x102810300 | add → forkWorkspace |
| 0x10281046c | add → indirect CreateAgent slot (see §5) |
| 0x1028109f4 | add → wake.Engine.Flush |
| 0x102810dd0 | add → workerBriefing |
| 0x102810ea0 | add → messages.Client.Send |
| 0x102811528 | add → boardRef |

The initial assignment uses the conversation message client (also used in generic subagent creation). This **does not** mean that subsequent communication uses the generic hub. The native worker config is constructed separately: `workerItem` calls ensureToolItems, renderWorkerPrompt, and several slice deletion/insert operations; inheritParentConfig calls config.InheritSubagentCascadeConfig, FoldCascadeConfigIntoAgent, workerBuiltinSkills and workerBrowserServers.

### Board, wake loop, persistence

`openSwarm` → openBoard (BL 0x102829f74) → Registry.Open (0x102829e2c). Registry.open calls ReadAnchor and SpannerBackend; Registry.create calls WriteAnchor. The current build has 547 functions in the native_swarm package family including board, filestore, registry and wake. No Spanner backend support is assumed solely from symbols; remote backend availability belongs to a separate investigation.

| Agent-side operation | Native code path |
|---|---|
| post_message | postMessageTool.Execute → channel resolution; CheckChannelMentions / CheckMemberMentions; wake.Engine.Flush (0x10281fb3c) |
| read_board | readBoardTool.Execute → readView (0x10282189c); wake.Engine.MarkSeen (0x102821be8) |
| swarm_wait | swarmWaitTool.Execute → wake.Engine.Park (0x10282a6dc) |
| kill | manageSwarmTool.kill → refuseCoordinatorTarget, killTargetNames, splitByOwner, killRemote, cleanupKilledWorkersScratch |

Native board reads/writes and membership updates can travel through interfaces, not only direct calls. Native heads, mentions and wake subscriptions drive conversation resumption. The role report distinguishes native non-cascading worker kills, name reservation, creator authority and optional skill-bound monitor/narrator.

## 4. Dynamic workflow path

The embedded skill at file offset 0x40c925e establishes these rules explicitly:

- The workflow is Python code, running in a separate interpreter, through tool `run_workflow`. The tool accepts inline Script or ScriptPath, arguments and description; saved workflow arguments can be schema-validated.
- `agent(prompt,schema,role,type_name,workspace,model)` is lazy. Python `parallel` fans out and waits for results; `pipeline` runs sequentially; `phase` and `log` track progress. `trajectory` can read earlier parent steps.
- Agents produce schema-validated structured results via the injected `finish` tool. A worker exiting without finish is a workflow error.
- **Workflow agents are main agents, not subagents.** They are hidden from the ordinary conversation list but individually linked from the workflow step. They do not automatically see the script or each other.
- Awaiting an agent is one-shot; calling a retained agent object creates sequential turns with one conversation identity. Failed turns raise but the object can remain usable. Python exposes the conversation ID after the run/failure; it is not a permanent swarm identity.
- Deleting a retained agent or ending the workflow terminates its lifecycle. Isolated workspaces are ephemeral and cleaned up. Parent cancellation stops running workflow agents.
- A parallel branch failure cancels siblings. A workflow is not automatically a persistent resumable DAG; process or controller recovery was not established. A schema provides structured output, not exactly-once execution.

### Direct machine evidence

| Call site | Source → target |
|---|---|
| 0x102a62c0c | RunWorkflowTool.Execute → decideScriptSandbox |
| 0x102a62d00 / 2e40 | Execute → loadScript / validateWorkflowArgs |
| 0x102a86e5c | Execute.func4.1 → runPythonWorkflow |
| 0x102a74ab4 | runPythonWorkflow → serveWorkflowRPC |
| 0x102a86ec4 | Execute.func3 → dispatchPrimitive |
| 0x102a87cec | dispatchPrimitive.func1 → runRegisteredAgent |
| 0x102a663b4 | runRegisteredAgent → runAgentWithManager |
| 0x102a668e0 / 6984 | runAgentWithManager → createWorkflowAgent / runAgentTurn |
| 0x102a66bc4 | createWorkflowAgent → withWorkflowFinishTool |
| 0x102a671c4 | createWorkflowAgent → indirect CreateAgent slot (see §5) |
| 0x102a67550 / 762c | runAgentTurn → runAgentUntilCanceled / agentFinishResult |
| 0x102a6cc64 / cca0 | multiUseTurn → createWorkflowAgent / multiUseAgent.setConversation |
| 0x102a6ce50 / d0dc | multiUseTurn → waitForAgentIdle / runAgentTurn |
| 0x102a63d58 | finishWorkflow → multiUseAgents.killAll |

The workflow's state registers agent entries and publishes progress; turn objects retain conversation IDs, pending operations and cleanup. The code also implements a nested tool adapter, workflow sandbox policy and permissions, installed workflow library resolution, Python RPC, and observable phase/result state. The script may use only exposed nested tools, so arbitrary cross-orchestration composition is a question of tool registration/permissions, not an automatic board dependency.

## 5. The shared creation seam — strongest architecture evidence

Previously we only had matching package names. Now the current binary's interface dispatch resolves a stronger relationship.

`CascadeManager.makeAgentExecutorOpts` at 0x102d27bf0 calls `CascadeManager.agentManager` at 0x102d27ca8. The latter calls `NewLocalAgentManager` at 0x102d28910, then returns a Go interface table at 0x10a54eba0 (ADRP/ADD at 0x102d28918–1c). The table contains six method pointers:

| itab byte offset | Method | Local implementation VA |
|---|---|---|
| 0x18 | CreateAgent | 0x10209a020 |
| 0x20 | GetAgentState | 0x10209a180 |
| 0x28 | GetTrajectory | 0x10209a2a0 |
| 0x30 | KillAgent | 0x10209a1f0 |
| 0x38 | ReviveAgent | 0x10209a110 |
| 0x40 | RunAgent | 0x10209a0b0 |

Native and generic handlers load a common interface pair from executor options at offset 0x148, then load method offset 0x18 and call it; workflow similarly loads 0x18 on its passed manager interface. Recorded instruction snippets:

| Mechanism | Method load VA | Indirect call VA |
|---|---|---|
| Native add | 0x1028103dc–e0 (options pair then slot 0x18) | 0x10281046c |
| Generic launchSubagent | 0x10355ee68–6c (options pair then slot 0x18) | 0x10355eee4 |
| Workflow createWorkflowAgent | 0x102a6714c (slot 0x18) | 0x102a671c4 |

See [creation-disassembly.txt](orchestration-trace/creation-disassembly.txt) and [entrypoints-2.41.1.json](orchestration-trace/entrypoints-2.41.1.json). This is compelling evidence of a shared local agent creation abstraction. The binary also includes hostClientAgentManager methods, so not every runtime instance necessarily uses the local concrete implementation. LocalAgentManager wraps callbacks to CascadeManager; workflow creation, generic child creation, and native membership setup each pass different specs.

**Common AgentManager does not entail common coordination storage.**

## 6. Does Teamwork use the native board?

**Not in the ordinary recovered dispatch path.** Evidence:

1. Teamwork templates direct generic invoke_subagent and send_message, with their own state artifacts.
2. Native add invokes board registry and wake engine explicitly; generic launchSubagent invokes its own configuration/workspace preparation and direct message client.
3. Native board-specific tools and workflow-side RPC/state are structurally separate.
4. An automated scan of all recovered functions in the relevant package families found zero direct ARM64 BL edges between the four groups:
   - native_swarm: 547 functions
   - runworkflow: 352 functions
   - teamwork registry: 11 functions
   - generic selected handlers: 16 functions

This negative result is bounded: it omits indirect calls, callback targets, inlining, dependency bridges, and model/script-selected tools. It does **not** prove Teamwork can never instantiate a native board or call run_workflow. Shared factories can receive different configurations. A runtime experiment must check board membership, generic lineage, tool availability, and workflow records for each command; search for a positive native board anchor/roster ID in Teamwork's conversation metadata, not simply words like swarm/blackboard.

The current binary evidence also does not establish why Google maintains both systems historically, or that one is a successor to another.

## 7. Consequences for this reconstruction

| Capability | Teamwork | Native Swarm | Dynamic workflow |
|---|---|---|---|
| Orchestration owner | LLM sentinel/orchestrators | LLM coordinator + peers | Python code |
| Agent classification | Generic subagents | Board-aware worker conversations | Main-agent conversations |
| Next action | Explicit dispatch / messages | Board mentions / wake loop | Await/parallel/pipeline / script logic |
| Role | Named archetype + specific brief | Board member role + adder + scoped task | Optional role + type_name + result schema |
| State | Generic hub, conversation messages, task files | Board roster, cursors, channels, wake state | Workflow step, phase, agent registry, result state |
| Reuse | Varies by template | Waiting worker handles successive assignments | Retained agent handle within workflow |
| Termination | Generic subtree kill | Named member kill, non-cascade | Agent object/workflow cleanup and parent cancellation |
| Multi-host evidence | Not established by this trace | Board join path | Host adapter available, no workflow-specific remote board requirement established |

**Recommendation:** one agent execution layer, three optional coordination policies. Do not build three kinds of unrelated agents. Preserve identifiable conversations and trajectories in the common layer. Implement native swarm board semantics in ABB as coordination, not as the only meaning of an agent. Teamwork role templates and verification patterns can be reproduced over common execution APIs; a script controller can operate on the same agent abstraction while maintaining its own lifecycle, results, and deterministic program scheduling.

Whether to unify all coordination on ABB is a design decision, not recovered original behavior. In particular, injecting every workflow or Teamwork child into the native board would alter its coordination contract. The optional transferable work item belongs to recovery when a conversation cannot continue, not as a substitute for conversation identity.

## 8. Evidence and next verification

- [calls-2.41.1.json](orchestration-trace/calls-2.41.1.json) — 113 selected functions, call locations, direct targets, BLR counts, package group counts.
- [trace_calls.py](orchestration-trace/trace_calls.py) — repeatable current-build ARM64 direct call extraction; uses existing pclntab extractor. No target execution.
- [entrypoints-2.41.1.json](orchestration-trace/entrypoints-2.41.1.json) and [extract_entrypoints.py](orchestration-trace/extract_entrypoints.py) — system slash registration, method table, current prompt offsets; fixed addresses require exact binary hash.
- [creation-disassembly.txt](orchestration-trace/creation-disassembly.txt) — selected instructions showing indirect creation and manager table.
- [orchestration.dot](orchestration-trace/orchestration.dot) — editable graph source.
- Archive 2.32.1 reports help contextualize the recovered current version but are not used as current addresses.

A controlled live test would use three minimal non-mutating tasks, inspect resulting conversation identities, monitor the native registry, generic hub, and workflow records, then stop the parent and compare retained identities. No such test ran here. The exact model-facing slash-command expansion for Teamwork beyond its registration and named root registry, current enabled preset variants, and arbitrary cross-composition are unresolved.
