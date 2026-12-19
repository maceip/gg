# Armorment

## Armory packaging, composition, jet-ski integration and engineering plan

**Status:** Design for planning; implementation deferred pending direction.

**Sole consumer:** `../jet-ski`.

**Deliverable of this revision:** the architecture, integration boundary, engineering requirements and staged engineering plan. This is not an implementation or a claim of measured performance.

**Deliberate omission:** testing and verification work is not specified in this revision. Release signing, notarization and declared CI/CD build steps are production work, not test phases.

## 1. Executive decision

Armory will be distributed as **one self-contained, signed executable per supported operating system and architecture**. There is no literal single executable that runs on both Windows and macOS: CPython, QuickJS, Pydantic Core and other native components are platform-specific. The shared source, corpus snapshot, protocol, version and release composition are one product; the native artifacts are:

- Windows 11 x64: `armory-mcp.exe`.
- macOS 15+ Apple Silicon: `armory-mcp`.
- Intel macOS: a separately approved later artifact, not an implied universal binary.

Each artifact contains Armory, embedded CPython, locked Python/native dependencies, the seven MCP façade tools, all fifteen capability declarations and schemas, code mode, notices and the explicitly selected offline corpus. It requires no sibling arsenal checkout, installed Python, package manager, source repository, `../jet-ski` source or runtime code generation.

Jet-ski launches Armory on demand through standard MCP over stdio. The shipped Antigravity product already has a genuine native MCP client; that must not be confused with the hand-written `13-reconstituted` Go system, which presently lacks that client. Armory will not build a second competing client or copy recovered Antigravity code. It will publish a small versioned descriptor that can bind to the existing native manager/connector or to a future reconstituted client based on the official Go MCP SDK.

Hundreds of logical agents **must not produce hundreds of Armory processes**. A bounded number of long-lived, workspace-affine stdio shards multiplex JSON-RPC requests. Shared immutable content indexes, partitioned mutable state, bounded execution lanes and fair admission replace process-per-agent or unbounded task-per-request behavior. Completion is event-driven, not a polling loop.

“Not detected by CrowdStrike” is not a technical guarantee that can be made for every sensor, policy or environment. Armory instead aims to avoid unnecessary suspicious behavior through normal signing, notarization, explicit extraction and state behavior, least privilege, no resident background functionality, and transparent release provenance. **No CrowdStrike bypass, sensor discovery, exclusion, unhooking, AMSI/ETW alteration, injection, obfuscation or security-product tampering is permitted.** Legitimate false-positive submission and ordinary behavior/code remediation are the response to a detection. This is low-noise, legitimate software engineering, not stealth or endpoint-security evasion.

Packaging does not turn discovery into execution. Git, Nuclei and its templates, C2 controllers, tunnels, Docker, Node, Go, Node-based workers, target scanners and independent containment infrastructure remain external or gated. `nuclei.web_scan` remains a truthful refusal until those prerequisites exist.

## 2. Current-state findings and constraints

### 2.1 Armory packaging and lifecycle

| Current behavior | Evidence | Consequence |
|---|---|---|
| Hatch wheel packages only `src/armory`, with broad dependency ranges and no release lock. | `pyproject.toml:1-28` | A deterministic native artifact and corpus distribution need new composition inputs. |
| Runtime discovery ascends from `ARMORY_ARSENAL`, cwd and package location to locate a checkout. | `src/armory/cli.py:21-45` | Packaged mode must never scan or absorb adjacent repositories. |
| Stdio is the suitable child transport; existing CLI has no resource/state profile. | `src/armory/cli.py:101-148`, `src/armory/api.py:101-153` | A jet-ski-specific stdio profile is required. |
| Service construction eagerly creates registry state, SQLite/key state, executors and workspaces. | `src/armory/service.py:32-48`, `src/armory/storage.py:29-83`, `src/armory/jobs.py:34-44` | Current child launch is not write-free or truly dormant. |
| QuickJS uses `sys.executable -I -E -m armory.quickjs_worker`, a timer thread and POSIX process groups. | `src/armory/sandbox.py:65-89` | A frozen executable requires an explicit private worker role and Windows process containment. |
| QuickJS has useful existing limits: 200 KB source, 80 host calls, 8-second default/10-second cap, 64 MB context, 256 KB stack and bounded messages. | `src/armory/sandbox.py:73-80,104-158`, `src/armory/quickjs_worker.py:125-175` | Preserve these limits while replacing the lifecycle and scheduling. |
| Capability jobs have a two-thread executor, unbounded submission queue and per-job timeout executor. Running timeout/cancel does not stop the adapter thread. | `src/armory/jobs.py:34-45,61-137,139-153` | One fixed, bounded process-based execution pool must replace unbounded pending threads. |
| Each stdio process has one random owner; `make_server` closes over it. | `src/armory/cli.py:115-120`, `src/armory/api.py:25-30` | Shared multiplexing would give every logical agent the same ownership namespace. |
| Persistent results are stored in SQLite and `result.json`; each artifact read loads the complete file and `job_get` rescans and hashes artifacts. | `src/armory/jobs.py:81-93,155-264` | Store result references and artifact metadata once, with bounded result chunks. |
| All state operations use one SQLite connection and `threading.RLock`, with many separately committed lifecycle operations. | `src/armory/storage.py:29-51,85-199,218-236` | WAL does not remove this global bottleneck; state ownership and transactions need redesign. |
| Job submission returns a queued record and only `jobs.get` exposes completion state. | `src/armory/jobs.py:61-79`, `src/armory/api.py:144-179` | Current normal completion encourages repeated polling and artifact scanning. |
| Offline data is read as real path-based files at fixed project-relative locations. | `src/armory/adapters/offline.py:20-32` | Release resources need controlled materialization or a resource abstraction. |
| Readiness and upstream commit information come from live repository paths and `.git`. | `src/armory/registry.py:538-615,717-794` | Immutable packaged metadata must replace repository probing in packaged mode. |
| `Policy` creates authorization material during initialization. `engage` resolves target network names; actual network scans remain disabled. | `src/armory/policy.py:41-48,79-114,189-198`, `src/armory/adapters/nuclei.py:22-29` | Idle requests must create no key or DNS traffic; no new network behavior is implied. |
| Existing authenticated WebSocket shares one Service while each connection creates a new owner. | `src/armory/websocket_transport.py:103-165` | Jet-ski mode is stdio-only; WebSocket is not used as a scale escape hatch. |

The current installed MCP Python SDK can create request tasks and correlate overlapping JSON-RPC requests by request ID. It also supports request cancellation and progress. Armory does not impose a global inbound request bound or connect these features to job completion. The source dependency permits a range of MCP SDKs (`pyproject.toml:13-19`); release packaging must pin the chosen behavior, not rely on an accidental development installation.

Static corpus review found the directly consumed offline content to be approximately **10.9 MB across 1,776 files**, compared with nearly 8 GiB of sibling checkouts. The small allowlisted subset is the packaging unit, not the complete repositories.

### 2.2 Confirmed Antigravity MCP client versus stage 13

**Correction to earlier shorthand:** “jet-ski has no MCP client” is true only for the hand-written stage 13 Go reconstitution. Shipped Antigravity has a complete MCP client and local-stdio subprocess path.

The following table distinguishes recovered implementation evidence from proposed Armory requirements. Static review of the currently installed Antigravity 2.41.3 application directly confirmed the current native call path. Older complete disassembly is identified as 2.32.1 by `../jet-ski/README.md:3-8`; the 2.41.1 saved orchestration trace does not constitute a direct MCP call trace. The locally cached official Go SDK at `~/go/pkg/mod/github.com/modelcontextprotocol/go-sdk@v1.9.1/mcp/` is API corroboration, not a declaration of Antigravity's exact vendored version.

| Shipped client role | Confirmed path | Evidence boundary |
|---|---|---|
| Server specification selects command/args/env/cwd, URL, enabled/disabled tools, prefixes, timeout, plugin/auth and tool-policy fields. | `McpServerSpec`, current getters in installed `language_server` at `0x1009e7240-0x1009e7680`; older offsets in `../jet-ski/05-disassembly/full/06-jetski-other.s:244668-244980` | Current schema has additional customization/install/builtin provenance fields beyond the archived 2.32.1 surface. |
| Nonempty `command` chooses `LocalSubprocessConnector`; nonempty `server_url` chooses streamable HTTP. | `../jet-ski/05-disassembly/full/02-jetski-cortex.s:277483-277487,277871-277875` | Reconstructed local path; no assumption of a generic command shell. |
| Local transport constructs `os/exec.Command(resolvedCommand, args...)`, assigns cwd and builds environment; SDK `CommandTransport` opens stdin/stdout. | `02-jetski-cortex.s:279723-279981`; current `createTransport` at `language_server@0x10212e980`; SDK `cmd.go:18-50` | Current environment is inherited, filtered/restored and then augmented with configured values. Armory requires a narrower environment in its own deployment profile. |
| Native `McpManager` creates an official `mcp.Client` session and connects it. | Current `startSession` at `language_server@0x1021476a0`, direct `Connect` at `0x102147858`; old native startup `02-jetski-cortex.s:295473-295703` | This is actual client implementation, not inferred from a configuration symbol. |
| Startup retrieves MCP tool definitions and applies them to server state. | Current `ListTools` wrapper at `0x1021464c4`, `applyToolsToState` at `0x102146664`; old `02-jetski-cortex.s:294125-294581` | Actual `tools/list` discovery exists. |
| Model-selected discovered tools execute via `CallTool` and the official SDK. | Current `language_server@0x1020cf440`, `callToolMCP@0x102123800`, SDK call at `0x102123e64`; old `02-jetski-cortex.s:272604-273016` | Actual outgoing wire operation is `tools/call`, not a speculative admin API. |
| Tool call timeout is bounded from configuration; zero defaults to 180 seconds. | Old `02-jetski-cortex.s:272976-273067`; current timeout `0x102123d74` and timeout handling `0x102123f3c` | Request timeout is not proof of descendant-process termination. |
| Session close, unexpected disconnect and manager close are implemented. | Current `McpManager.Close@0x102148770`; old `02-jetski-cortex.s:295797-296226,299537-299586` | Both SDK and native wrapper have shutdown logic; Armory must still own complete descendant cleanup. |
| SDK command close closes stdin, waits, escalates to terminate/kill; native session wrapper applies a shorter bounded sequence. | Official SDK `cmd.go:70-112`; old native `02-jetski-cortex.s:271234-271424` | No recovered proof of a universal process-tree or Windows Job Object guarantee. |

The official APIs visible in the native binary and API-corroborating SDK source are `github.com/modelcontextprotocol/go-sdk/mcp`, including `mcp.NewClient`, `Client.Connect`, `CommandTransport`, `ClientSession.ListTools`, `ClientSession.CallTool`, `Close` and `Wait`. This is **not** a `mark3labs/mcp-go` client.

An older generic `call_mcp_tool` accepted `{ServerName, ToolName, Arguments}`, but current 2.41.3 retains dynamic MCP providers/wrappers rather than all of the old generic tool method set. Armory therefore targets discovered MCP descriptions and schemas, not an invented public `CallMcpTool` RPC. `CallMcpAppTool` is a separate app-specific facility and is not part of this integration.

In contrast, `../jet-ski/13-reconstituted/cortex/tools/tools.go:37-71` has a handler-only map with `read_file`, `write_file`, `list_dir`, `search` and `run_command`. Its README explicitly describes incomplete reconstruction (`13-reconstituted/README.md:11-21`). There is no MCP implementation wired there. `../orchestrator` represents another current hand-written seam, not recovered Antigravity source.

### 2.3 Orchestration scope and the actual scale problem

Antigravity's recovered agent orchestration uses concurrent conversation/agent identities sharing an AgentManager creation seam; native-swarm, teamwork and dynamic workflows are different roles, not different network protocols for Armory. Recovered defaults include 16 children per `invoke_subagent` batch and a 128-record limit per orchestrator (`../orchestrator/cortex/subagents/subagents.go:21-28`, `../jet-ski/06-reports/SWARM-SCALE-AND-HIERARCHY.md:73-92,177-203`). This means 600 logical agents require multiple agent partitions, not simply increasing a hub constant to 600.

MCP scoped accessors filter server specs over a manager; they are not proof of one MCP child per agent (`02-jetski-cortex.s:289916-290018,300547-300807`). Workspace roots, credentials, server config, logical agent/conversation, MCP session, JSON-RPC ID and durable job are separate identities and must remain so.

Current stage 13 also serializes same-turn tools and has mutable shared workspace registry state (`13-reconstituted/cortex/tools/tools.go:37-49,70-96`, `cortex/engine.go:168-205`). Its policy guardian treats unknown tools as ordinary non-shell tools (`policyguardian/guardian.go:113-124`). Those are reconstitution gaps and policy requirements for its maintainer, not reasons to couple Armory to its internals.

Supporting **600 logical agents issuing requests, awaiting results without polling, receiving fair admission and cancelling promptly** is the design objective. It is not an unsupported claim that an unspecified host can execute 600 CPU-intensive scans or QuickJS scripts simultaneously. Heavy concurrency is explicitly bounded by host resource budgets.

### 2.4 Recovered Antigravity skill and MCP policy flow

Follow-up read-only research into the recovered product and private archive clarified how global MCP and skills reach orchestrating swarms. Evidence is from the archived Antigravity 2.32.1 disassembly/symbols and the 2.41.1 orchestration trace; the archive has no 2.41.3 artifact, so 2.41.3-specific claims remain separate from this recovered evidence.

Recovered behavior:

- **MCP is process-scoped, not fleet-global.** A startup-created `McpManager` is attached to the running `CascadeManager` and shared by agents in that process. It is not an OS-wide, user-wide, or multi-host singleton; custom/SDK contexts can create alternate managers. Remote swarm members do not receive the manager over the board; they resolve local configuration.
- **Global means definition scope, not unrestricted access.** `McpServerSpec` carries an explicit `is_global` marker and `config_path`; global/user plugins can carry both MCP servers and skills. Workspace skills use `<workspace>/.agents/skills/<name>/SKILL.md` with `.agents/skills.json`. Enterprise policy uses `admin_settings.json` (`mcpEnabled`, `mcpAllowlist`, MCP settings/overrides, plugin/marketplace switches, plugin kill switches).
- **Agents see a scoped projection, not the raw manager.** `McpManager.ScopedAccessorFor` filters specs through admin enablement/allowlist/server overrides; `ScopedAccessor` resolves specs, merges allowed specs, and applies `IsToolEnabled`. Server/tool enable/disable lists, lazy/eager loading, prompt omission, visibility, strict argument validation, and permissions further narrow exposure. A connected server does not mean a given agent can see or call its tools.
- **Workspace roots and agent/conversation identity travel separately.** `AddWorkspaceRoots` is shared by manager and scoped accessors; MCP calls carry parent/root conversation, agent name, artifact paths, and workspace paths. Whether an external MCP subprocess honors roots or is OS-sandboxed was not established.
- **Skills are discovered as a merged scoped set, then narrowed for runtime.** Discovery combines global/personal, plugin, and workspace scopes with shadowing; `SkillsConfig` carries builtin names, exclusions, inherit-user, preload names, and explicit paths. `narrowSkillsForRuntime` filters the active set. Skills are principally instructional metadata; a skill role or name is not itself a tool grant. A compiled schema exposes `Skill.allowed_tools`, but its enforcement path was not traced.
- **Children get explicit inheritance modes, not blanket inheritance.** Teamwork/generic subagents inherit and fold parent subagent Cascade config plus selected overrides; native-swarm workers additionally rebuild tool/skill/browser-server config (`workerBuiltinSkills`, `workerBrowserServers`, `workerItem`/`ensureToolItems`). Recovered schemas show `subagentMcpConfig`, `SubagentSkillsConfig` (`inherit_config` / `none_config` / `override_config`), and `DefineSubagent.tool_names`. Dynamic-workflow parent MCP/skill inheritance is not proven. Remote workers receive mission text and construct their own local engine and five built-ins in the handwritten trees; no recovered board protocol transfers global definitions, credentials, or skills.
- **Permission and customization trust are separate gates.** Workspace trust gated onboarding, plugin trust/restriction, MCP enable/allowlist/scoping, MCP tool visibility/enablement, and action permissions all narrow execution. Exact precedence between all these policy layers was not fully decoded. The current handwritten `orchestrator` and `13-reconstituted` implement none of this; their `McpEnabled`/`McpAllowlist` struct is inert, local subagents are metadata records, and `PolicyGuardian` has no MCP branch (unknown tools take the permissive non-shell path).

Implications for Armory:

1. Keep capability/skill **definitions** globally cataloged and immutable, but compute an **effective policy projection per agent/workspace/turn**; never treat global catalog presence as access.
2. Keep four scopes distinct: definition scope (global/personal/plugin/workspace), runtime scope (workspace roots + conversation/agent), action authorization (receipts/permissions), and transport scope (shared broker/session pool).
3. Model child inheritance explicitly with `inherit` / `none` / `override` for MCP servers and skills, plus explicit per-agent tool allowlists. Do not propagate an orchestrator's full tool set. Remote members resolve local configuration; do not assume board-carried credentials or definitions.
4. Treat skills as instructional/schema metadata that suggests capabilities. Tool authorization remains a separate predicate: admin/allowlist gate, server enabled/visible, tool enabled in scope, workspace trust, principal allowed, and policy approved.
5. Apply the same predicate at discovery and invocation; reject unknown/unclassified tools by default rather than falling through to a permissive "non-shell" rule.

## 3. Target architecture

### 3.1 One artifact, bounded process topology

```text
Native release composition (no runtime monorepo)
┌─────────────────────────────────────────────────────────────────┐
│ armory-mcp[.exe]                                                │
│ CPython + locked dependencies + Armory + QuickJS worker role    │
│ immutable corpus archive + resource manifest + legal notices    │
│ adapter-worker role + bounded MCP-broker role                   │
└─────────────────────────────────────────────────────────────────┘
                              │
                 ordinary installation, no auto-start
                              ▼
Jet-ski Antigravity native MCP manager or explicit SDK bridge
  • workspace/scoped policy       • immutable tool-schema snapshot
  • multiplexed JSON-RPC IDs      • bounded fair request admission
  • cancellation/deadlines        • no agent-owned subprocess
                              │
             bounded, workspace-affine Armory shard pool
             (stdlib stdio request blocking; no status poll)
                              │
        ┌─────────────────────┴──────────────────────┐
        ▼                                            ▼
 immutable per-snapshot corpus/index          per-shard state writer
 shared by all broker/worker processes         private SQLite + artifact root
        │                                            │
        ▼                                            ▼
 fixed read/query lanes                    bounded killable worker pool
                                                  + QuickJS one-shot lanes
```

One binary supports three private process roles selected before normal public argument parsing:

1. **MCP broker:** stdio protocol, static metadata, admission, read-only requests, scheduling and lifecycle.
2. **Adapter worker:** processes explicitly authorized bounded offline validations/read queries, with a private request/result protocol and no public listener.
3. **QuickJS worker:** executes one source payload in a fresh constrained QuickJS context, with the existing frozen host bindings and then exits.

All roles are in the same signed executable. Multiple bounded broker/worker processes from one artifact do not violate the one-binary requirement. They are not installed as separate daemons or one child per agent.

### 3.2 Immutable resources and mutable paths

| Resource | macOS | Windows |
|---|---|---|
| Executable | `~/Library/Application Support/Armory/mcp/<version>/<arch>/armory-mcp` | `%LOCALAPPDATA%\Armory\mcp\<version>\<arch>\armory-mcp.exe` |
| Materialized immutable corpus/index | `~/Library/Caches/Armory/corpus/<snapshot-digest>/<platform>/` | `%LOCALAPPDATA%\Armory\Cache\corpus\<snapshot-digest>\<platform>\` |
| Broker/partition state and artifacts | `~/Library/Application Support/Armory/state/<workspace-id>/<partition-id>/` | `%LOCALAPPDATA%\Armory\state\<workspace-id>\<partition-id>\` |
| Freezer runtime extraction | Platform temporary directory using the selected freezer's documented mechanism; explicitly disclosed | Same rule, using native per-user temporary paths |

No runtime writes belong in the executable directory, `/Applications`, `Program Files`, `~/Downloads/GG`, the embedded corpus archive or `../jet-ski`. State directories are owned by the current user and intentionally created only when needed. The deployment descriptor never uses these internal implementation paths as model-controlled arguments.

Normal installation creates the executable and release metadata only. It does not materialize corpus, state, logs or key material until the relevant request. Removal of an installed executable stops future launches; ordinary uninstall does not silently delete user-retained jobs without an explicit data-removal choice.

### 3.3 Dormant states

**Installed-at-rest:** no process, listener, socket, Windows service, scheduled task, launch agent/daemon, startup entry, tray application, C2, tunnel, beacon, updater or background repair. Installation does not initiate an Armory MCP child.

**Idle broker:** launched only by jet-ski after explicit workspace trust and Armory enablement. It waits on MCP stdin, not a timer-driven polling loop. It does not scan directories, open/listen on sockets, create jobs or keys, initialize SQLite, create worker threads/processes, build content indexes or perform DNS lookups. Static MCP initialization and `tools/list` do not activate state or the corpus.

**Active request:** bounded request-scoped resources are activated. The immutable index opens on first relevant request; state opens only for a state-requiring operation; only `armory_code_execute` starts QuickJS. After completion, request-scoped workers terminate or return to a fixed bounded pool. An inactivity deadline causes the broker to exit rather than maintain a permanent helper.

Jet-ski mode defaults to bounded ephemeral session state in the designated per-user directory, created on first state use and removed by the owner when safe. Explicit opt-in durable retention is a separate profile, not an accidental consequence of startup. Parent death and stdin EOF are exit signals. Idle and shutdown waiting uses events and deadlines, not status-sleep loops.

### 3.4 High-fanout topology

Jet-ski maintains a lightweight logical lane for each logical agent containing its trusted principal/workspace, catalog generation, deadline/cancellation and in-flight counters. It does **not** give each agent an Armory process, MCP connection, QuickJS child or polling goroutine.

Pool keys include canonical workspace/root-set scope, server-spec digest and credential scope. For Armory's root-independent static catalog, shared workspace-oriented pooling is allowed. Agent/job affinity uses stable trusted `(workspace_id, principal_id)` routing. A model-provided `agent_id`, shard ID or owner argument is never authoritative.

A logical-agent count determines lightweight identity records, not worker counts. These initial **admission profiles** are engineering starting limits, not throughput claims:

| Profile | Logical agents | Broker stdio shards | Pending MCP requests per broker | Indexed read slots per broker | Adapter process lanes per broker | QuickJS live lanes per broker | Heavy queue per broker |
|---|---:|---:|---:|---:|---:|---:|---:|
| Small | 20 | 1 | 64 | 16 | 4 | 2 | 64 |
| Medium | 30 | 2 | 64 | 16 | 4 | 2 | 64 |
| Fleet | 600 | 8 workspace-oriented partitions | 128 | 32 | 8 | 2 | 128 |

For the fleet starting profile, 600 logical agents correspond to at most eight broker children, 64 bounded adapter process lanes total and 16 simultaneous one-shot QuickJS processes total—not 600 of each. Host CPU/RAM policy may reduce counts but must not silently raise them. A per-agent default allows one running and one queued heavy request, eight pending MCP requests and a separately bounded lightweight read quota.

A fleet requires enough jet-ski orchestrator partitions for the desired logical-agent registry, rather than bypassing the current 128-agent-per-hub invariant. These partitions route to workspace-aligned bounded Armory shards. This plan does not implement a 600-agent local scheduler inside Armory and does not assume one current reconstituted hub supports 600.

### 3.5 Multiplexing, admission and fairness

Each broker connection has one serialized request writer, a continuously draining bounded response reader, a bounded pending-request map and independent bounded stderr drain. Responses can be out of order and are matched solely by session-scoped JSON-RPC ID. Caller context maps `(upstream_session_id, upstream_request_id)` to `(broker_generation, downstream_request_id)`. IDs are generated by trusted infrastructure, never supplied by model code.

MCP's ability to carry concurrent requests is **not** a license for unbounded admission. Jet-ski and Armory independently enforce pending-request ceilings and separate lanes for control, immutable reads, code mode, durable jobs and state writes. Queue-full behavior is explicit overload/backpressure before workspace/state creation. Local waiting parks on capacity notification; there is no periodic `sleep`/status-request loop.

Fair admission uses weighted deficit round-robin or equivalent across workspace/principal lanes. Deadlines expire while queued. One agent cannot monopolize a workspace or block cancellation, completion, `tools/list`, health or shutdown traffic. No global lock is held while executing an adapter, awaiting MCP output, waiting on a worker, or notifying subscribers.

Cancellation targets the exact downstream JSON-RPC request and the associated job. Queued jobs transition atomically to cancelled; child-based execution receives a bounded grace then native process-tree termination. Existing or possible side effects return `unknown_outcome`, not a false failure or success. Automatic request replay after timeout requires an explicit idempotency decision; it is never a default.

### 3.6 Completion without polling

Normal `armory_capability_call` awaits a terminal result for the originating request whenever possible:

1. Validate principal, capability schema, policy and admission.
2. Transactionally record accepted state and follow-up event cursor.
3. Park the request on an event future and execute on an admitted bounded worker.
4. Publish coalesced `notifications/progress` for accepted, admitted/running, artifact committed and terminal state, when negotiated.
5. Complete the original JSON-RPC request with the final result or a bounded result descriptor.

`armory_job_get` is retained for explicit inspection/recovery, not as the ordinary wait mechanism. Detached work may use an event-backed `armory_job_await`: one held request, last observed event sequence and a bounded deadline; it replays missed events and waits for a terminal event rather than repeated queries. It does not rely on the Python SDK's deprecated experimental task facility.

Every job event has a monotonically increasing per-job sequence. Notification occurs only after its state transaction commits. Terminal state is single-assignment. An idempotency key prevents a transport retry from silently creating duplicate durable work. Ordinary completion consumes no polling thread or CPU while waiting.

### 3.7 Immutable content index and mutable state

A designated release/content builder creates one normalized immutable snapshot index containing project/capability metadata, documentation offsets, parsed/validated read-only datasets and necessary filename inventories. The index carries the source snapshot digest and schema version. Materialization is atomic; there is no per-shard first-request cache stampede or duplicate Python cache across adapter workers. Runtime platform prerequisites are a separately bounded overlay, never modifications to the content snapshot.

Adapter processes access the immutable index read-only. Requests receive validated typed data or bounded file content, not arbitrary host paths chosen by a guest. Read/query operations use fixed bounded slots and budgets. Content generation replacement atomically points new requests at the new snapshot; old readers finish their current bounded operation before their generation closes. Availability changes do not redefine MCP tool schemas.

Mutable state is partitioned per broker shard. Stable rendezvous assignment of `(workspace_id, principal_id)` keeps normal job follow-up, cancellation and artifacts on that shard. A random connection owner no longer represents the durable principal. Persisted job records contain the trusted workspace/principal, visibility, owning partition, idempotency key and monotonic event sequence. Direct job access requires authorization against those attributes; knowing a 128-bit job ID alone is insufficient.

Each partition owns one bounded typed state-writer queue and private SQLite database/artifact root. Read requests use bounded read-only connections. The writer alone performs mutations in grouped transactions: accepted job+queued event+audit, running state transition+event, terminal result summary+artifact metadata+terminal event+audit, cancellation transition+audit, and authorization nonce consumption. No more than one writer owns a partition.

Artifact hashes and byte sizes are computed at the atomic artifact write and stored in a dedicated table; subsequent reads do not rescan/rehash every file. Large results are a bounded artifact reference plus a small summary, not entire duplication in SQLite and a JSON file. Inline MCP results default to at most 64 KiB; artifact reads retain the existing max-10 MB file bound and max-100,000-character chunks, with streaming offsets rather than whole-file reads.

## 4. Corpus and release composition

### 4.1 Snapshot schema

The release uses `armory.corpus-snapshot/v1`, derived from `../arsenal.lock.json`, plus explicit file selection rules tied to the adapter resource contracts. It never recursively packages `/Users/mac/Downloads/GG/*`.

Each project record contains canonical ID, upstream URL, immutable commit, classification and notice/license IDs. Each file record contains logical path, source-relative path, size, SHA-256, behavior (`content`, `metadata`, `name-only`) and `optional`, `copyleft` and `private-derived` flags. The root manifest records corpus version, creation timestamp, target platform, minimum compatible Armory version, canonical archive digest, builder source revision, dependency lock digest and signer identity.

The selected corpus includes:

- Argus schema, benchmark/range manifests, required threat-model ground truth and explicit immediate `src/` filename inventories for `argus.inspect_benchmark`. Do not copy entire vulnerable applications, synthetic credentials or exploit payloads when only filenames are consumed.
- Main MIT signature rules and Sigma index. The optional AGPL signature set defaults to **excluded** unless its reciprocal source, notices and distribution obligations are deliberately included in a particular release.
- APTS harness schemas and lock, plus APTS requirements, with Apache schema terms and CC BY-SA 4.0 attribution/share-alike information for the requirements.
- Detection IOCs and scoped detection files, retaining upstream context, expiry/review fields, private-derived content classifications and “lead, not verdict”/exposure disclaimers.
- Landscape documentation and Impacket `examples/*.py` for indexing; neither input is executed by packaging or Armory indexing.
- Explicit project documentation and top-level/file inventory required by `arsenal.inspect_project`, with normalized structural metadata where that replaces unnecessary source files. Never synthesize `.git` directories or private/secrets-bearing placeholders.
- Root summaries and license/notice material required by the catalog, with release-cleared redistribution rights.

No `.data`, `.venv`, user credentials, `.git` histories, jet-ski archives, scratch directories (`my-shot`, `shot`), upstream application trees or unrelated applications enter the corpus by globbing. License review includes Armory Apache-2.0 separately from CPython PSF terms, dependency terms, QuickJS attribution, Impacket's modified terms, APTS CC BY-SA and any optional copyleft content.

### 4.2 Materialization and release-read data

Build-time canonicalization writes sorted normalized relative paths, fixed metadata and no symlinks. The compressed archive and manifest are embedded and read-only. Before use, the broker validates manifest/archive/compatibility identity. Extraction rejects absolute paths, `..`, duplicate entries, symlinks, unexpected file types and out-of-bound sizes/counts. It creates a bounded sibling staging directory, hashes content during extraction and atomically publishes it as an immutable corpus generation.

Release index generation is an explicit content-build stage, **not** an added testing stage. Selected inputs are parsed or organized into the immutable index without executing their source programs. Mutable runtime state is never written to this index. An incomplete or incompatible new corpus cannot serve requests until atomically ready; old signed content may continue only if its policy allows it. Default packaged operation maintains no updater and never downloads or upgrades a corpus in the background.

Release accompanying metadata includes a SHA-256 manifest, SPDX/CycloneDX SBOM, per-platform locked dependency inputs, source commits, reproducibility/build provenance, supported-target manifest and third-party/corpus notices with corresponding-source locations. Corresponding source and license networks are satisfied through release-provided material or a stable offer, not a first-run egress requirement.

## 5. Private worker and Windows/macOS engineering

### 5.1 Entry and protocol isolation

The same executable enters an internal mode before ordinary CLI parsing via a fixed private role and a per-invocation random handshake carried only on a dedicated private channel. The worker role is not a general Python interpreter, arbitrary-code CLI, file loader or network proxy. It cannot inherit the public MCP stdio streams or arbitrary environment variables and ignores Python site/user paths and unrelated startup configuration.

The parent starts workers directly using the canonical executable path, fixed argv and explicit native handle/descriptor inheritance. `PYTHONPATH`, user site packages, shell lookup, arbitrary environment inheritance and helper discovery are not used. Runtime/freezer-internal coordination is explicitly scoped to this private channel where technically required, without exposing inherited credentials to the guest.

QuickJS remains one-shot, fresh-context, bounded and parent-mediated. Host calls carry only the selected frozen Armory operations and trusted request context, not guest-selected SQL paths or environment handles. Workers do not open state/corpus independently unless the future adapter-worker protocol explicitly grants them a narrow read-only resource. Output and private messages stay within the established bounds.

Adapter work runs in a fixed process pool, not timeout-wrapped Python threads. Each adapter worker handles one bounded authorized offline request with a private artifact directory and read-only corpus access. Cancellation or expiry terminates its process tree; a replacement worker is started on demand, limited by the fixed pool budget. No per-request nested executor or abandoned running adapter thread is permitted.

### 5.2 Process ownership

macOS uses parent-owned process groups/sessions, careful descriptor hygiene, bounded grace and reap of all child processes. Windows uses native Job Objects with kill-on-close for the top-level Armory child and its private workers, explicit handle inheritance and descendants that cannot escape due to breakaway configuration. No global job-object name, WSL, Cygwin, shell or POSIX emulation is used.

The official Go MCP `CommandTransport` has a bounded close/terminate/kill sequence, but this plan does not assume that it kills every descendant on both platforms. Jet-ski's launch integration must add a kill-on-close Windows Job Object and POSIX descendant cleanup at the top-level process boundary, while Armory independently owns its own workers. Dormant child shutdown closes MCP input/output and awaits the owned resources within the declared grace, with final forced termination when needed.

### 5.3 Native files and credentials

A small native filesystem/security abstraction supplies safe create/open/replace/atomic-rename, regular-file validation, bounded path normalization and private ownership. macOS uses restrictive modes and no-follow file semantics where supported. Windows uses explicit per-user ACLs and ownership, avoids inherited broad ACLs, defines reparse-point/symlink behavior, and never pretends Unix `chmod`/`fchmod` yields equivalent protection.

Per-broker ephemeral profile data is private to the user; retained state is explicitly per-workspace/per-partition. Authorization receipts remain scoped to exact capability, normalized target, resolved addresses and expiry and additionally bind workspace/principal and a compatible policy generation. A receipt or job ID must never place plaintext credentials in jet-ski logs, trajectory arguments/results, command lines or tool definitions.

On Windows the packaged `source` and scan-profile CLI paths are not silently ported through the current Unix-only Git `PATH`/`/opt/nuclei` defaults. The default jet-ski profile does not invoke Git or Nuclei. Planning reports logical, platform-labelled command plans and actual gated readiness; it does not claim to perform scans.

## 6. Jet-ski integration

### 6.1 Deployment-bound launch contract

Armory publishes `armory.mcp-stdio-child/v1`, not an Armory-specific replacement for MCP. It binds a preinstalled exact binary and corpus version into the consumer's existing MCP stdio connector. Native Antigravity maps it to its `McpServerSpec` command/args/cwd/env/timeout and tool-policy fields. It is an installation-supplied in-memory descriptor, not an arbitrary workspace-writable file.

```json
{
  "contract": "armory.mcp-stdio-child",
  "contractVersion": 1,
  "serverId": "armory",
  "binaryVersion": "<semver>",
  "corpusVersion": "<snapshot-id>",
  "executable": "/absolute/native/path/armory-mcp",
  "sha256": "<64 lowercase hex>",
  "args": ["--profile", "jetski", "--partition", "<partition-id>", "stdio"],
  "cwd": "/absolute/trusted/workspace",
  "env": {},
  "sensitiveEnvKeys": [],
  "timeoutsMs": {
    "initialize": 10000,
    "call": 180000,
    "cancelGrace": 2000,
    "shutdownGrace": 2000
  },
  "idleTimeoutMs": 300000,
  "maxMessageBytes": 1048576,
  "maxResultBytes": 65536,
  "maxStderrBytes": 65536
}
```

The deployment provider verifies the publisher, artifact signature and digest at installation/update, supplies the canonical absolute path and emits the immutable descriptor. Jet-ski does not search `PATH`, fetch a binary on demand, guess a config-file path, invoke a shell, use `run_command` as a transport or import Armory's Python sources. It must ensure Antigravity's inherited-and-augmented environment behavior does not leak gateway keys, board credentials or workspace secrets into the child. Sensitive keys never appear in arguments or descriptors.

A version mismatch, digest mismatch, schema incompatibility, duplicate tool name or corpus/served-catalog mismatch is a launch/registration failure, not silent fallback to a checkout. Contract version and MCP protocol version are independently negotiated. Unknown additive fields may be ignored only by explicitly compatible minor readers; incompatible major versions fail closed.

### 6.2 Client and manager integration paths

For the current Antigravity product, use the existing **`McpManager → ConnectorRegistry → LocalSubprocessConnector → official Go SDK ClientSession → discovered MCP tool provider`** path. Armory supplies only the server executable and descriptor, not a replacement MCP client or universal control-plane RPC.

For stage 13 or orchestrator, the missing consumer implementation should reproduce that boundary with the official `github.com/modelcontextprotocol/go-sdk/mcp` rather than bespoke MCP wire parsing or an assumption that `mark3labs/mcp-go` matches the native product. The Armory repository does not import or vendor jet-ski's private `google3/...` packages, archived disassembly, harness, app bundle or reconstituted module.

A bounded supervisor may sit within that consumer adapter to multiplex the fixed broker shard pool, but it does not start a separate server for every logical agent or expose cross-workspace root sets unintentionally. Scoped-accessor filtering, workspace roots, user/workspace policy and credentials remain distinct from the physical MCP connection pool. A root-set change creates/selects a new pool generation; old calls drain against their old generation.

### 6.3 Discovery, schema and policy

Armory's seven MCP names and schemas are stable for a given protocol/catalog generation. They remain:

- `armory_code_execute`
- `armory_catalog_search`
- `armory_capability_call`
- `armory_job_get`
- `armory_job_cancel`
- `armory_engage`
- `armory_engagement_plan`

The consumer discovers them once per broker generation, not once per agent. It canonicalizes and hashes the list and input schemas, requires every active shard in a pool to agree, and publishes one immutable tool-registry generation atomically. Consumer tool names use `armory__armory_<operation>`; collisions or description/schema disagreement fail closed. Each turn pins a catalog generation; new turns use a new immutable snapshot if a deliberate tool change occurs. No periodic `tools/list` polling is permitted. A true tool-list change advertises `tools.listChanged` and triggers a one-time generation barrier.

Capability availability remains metadata within stable MCP façades. Adding/removing offline content does not silently redefine model schemas or require an agent-by-agent discovery burst. The reconstituted handler-only `tools.Registry` needs descriptor metadata—name, description, JSON schema, origin/generation and dispatch—in a consumer-owned adapter; its insertion is conceptually near `cmd/jetskictl/main.go:189-200`, but this Armory change does not edit that project.

Discovery and invocation apply the same predicate: server allowed **and** tool visible **and** tool enabled in scope **and** workspace/principal allowed **and** policy approved. Explicit risk classes distinguish read-only catalog/metadata reads; code execution; capability invocation; job cancellation; artifact retrieval; and target authorization/engagement. Mutating, code-executing, cancellation and engagement tools default to request-review and must not inherit the reconstitution's unknown “non-shell” allow rule.

### 6.4 Consumer responsibilities and failure behavior

The consumer must:

- Require explicit workspace trust and Armory enablement before first broker creation.
- Launch with direct argv, bounded environment, bounded stdout frames/results and independently bounded stderr. Never log secrets or receipt contents.
- Carry cancellation and request deadlines; map request IDs to the right logical lane; never trust model-supplied ownership.
- Refuse duplicate requests using non-unique idempotency keys; never automatically retry a potentially mutating timed-out call.
- Route detached follow-up/cancellation to the owning stable principal/partition. Never disclose a merely known job ID across workspace/policy boundaries.
- Stop new calls during shutdown, cancel in-flight requests, close MCP stdin/session, allow the declared grace and terminate the entire process tree.
- Ensure code execution and Armory calls cannot be reached through a global policy bypass or global shared budget. Per-principal/workspace counters are required by the consumer's policy integration.

The current stage 13 `run_command` uses a shell and captures unbounded output (`13-reconstituted/cortex/tools/tools.go:223-262`); it must **not** be repurposed as this integration. The consumer's missing lifecycle, MCP client and descriptor registry are separately owned work. This document does not imply modifying or cleaning the entire messy jet-ski repository.

### 6.5 Global definitions, scoped access, and agent inheritance

The shape of the boundary follows the recovered Antigravity model:

```text
Global definitions (one immutable catalog/pack set)
  capability/skill manifests, MCP server specs, tool schemas, policy metadata
                    │
                    ▼
Admin + workspace trust + allowlist + plugin enablement gates
                    │
                    ▼
Per-agent effective scope (conversation/tree, workspace roots, risk class)
  - ScopedAccessor-like view of servers/tools/skills
  - explicit inherit / none / override from parent
  - explicit per-agent tool list where defined
                    │
                    ▼
Discovery (tools/list) and invocation both evaluate the same predicate:
  enabled ∧ allowlisted ∧ visible ∧ tool-enabled-in-scope
  ∧ workspace-trusted ∧ principal-allowed ∧ policy-approved
```

Rules:

- **Definitions are global; grants are local.** A skill or MCP server may be installed once and cataloged for all agents, but an agent sees only its scoped projection. No agent receives an unfiltered manager view.
- **Do not conflate scopes.** Global/personal/plugin/workspace definition scope is independent of workspace roots, conversation identity, MCP transport session, and action-permission receipts.
- **Skill ≠ grant.** A skill provides instructions, trigger language, examples, and typed schemas. Its referenced capabilities remain subject to the full policy predicate. `allowed_tools`-style hints are advisory unless the consumer enforces them.
- **Explicit child inheritance.** Orchestrator-to-subagent propagation uses `inherit`, `none`, or `override` for skills/MCP config, plus optional explicit tool names. Native-swarm/teamwork curation may further narrow. Dynamic-workflow and remote-member inheritance must be explicitly specified rather than assumed.
- **Remote members are local-first.** A remote member resolves its own local configuration, credentials, and policy; the swarm board carries mission/role coordination, not MCP managers, global skill definitions, or secrets.
- **Same predicate at both ends.** `tools/list` discovery and `tools/call` invocation evaluate the same admission/visibility/trust/principal/policy checks. An unknown or unclassified tool is denied by default, never admitted by a permissive generic branch.
- **Trust and permissions are layered.** Workspace trust, plugin trust, admin allowlist, server/tool enablement, prompt visibility/lazy loading, and action approval are separate controls. A test/implementation must not collapse them into one boolean.

## 7. Engineering requirements

The following requirements are the initial implementable baseline. “Support” means shipped native behavior within the declared platform matrix; it does not imply every logical request executes simultaneously.

### Packaging and platform

- **PKG-001 — Native artifact boundary:** Produce exactly one signed executable per target containing runtime, dependencies, MCP server, corpus/index, worker roles and notices. No Python installation, package resolver or sibling checkout is required at runtime.
- **PKG-002 — Initial target matrix:** Windows 11 x64 and macOS 15+ arm64 are independent native build outputs. Intel macOS and cross-OS portability of the same file are not assumed.
- **PKG-003 — Immutable dependency and content locks:** Exact recursive dependency artifacts/hashes, CPython source/runtime origin, native modules, native builder toolchain, corpus and upstream commits are recorded before native build composition.
- **PKG-004 — Native build isolation:** Build each target on its target platform from a clean, explicitly staged dependency/corpus set; never freeze the existing `.venv`, `.data`, scratch directories or arbitrary checkout content.
- **PKG-005 — Disclosed extraction:** Runtime/native-library extraction and corpus/index caching must use bounded private per-user locations and documented native launcher behavior. No claim of literal no-extraction execution or stealth extraction is permitted.
- **PLATFORM-001 — Windows primitives:** Supply native ACL/private-file, canonical-path/reparse-point, direct-argv, handle-inheritance and Job Object implementations. Do not use shell, WSL or a Unix emulation layer.
- **PLATFORM-002 — macOS primitives:** Supply restrictive per-user modes, no-follow/regular-file semantics, process-group ownership and signed hardened-runtime execution for all private roles.
- **PLATFORM-003 — Safe defaults:** Paths, cwd, executable, environment, schema limits and runtime profiles are explicit and validated; no ambient `PATH`, upward checkout walk, inherited credential environment or arbitrary working-directory discovery in jet-ski mode.

### Corpus and content safety

- **CORPUS-001 — Explicit snapshot:** Package only allowlisted files/records bound to immutable upstream commits, relative paths, sizes and SHA-256 digests. Exclusions are deny-by-default rather than hand-maintained sensitive-file filters.
- **CORPUS-002 — Atomic materialization:** Build a complete read-only corpus/index generation before serving; reject traversal, duplicates, links, incompatible schema, oversized content and invalid hashes.
- **CORPUS-003 — Shared read-only index:** Parser-built indexes and documentation offsets are immutable per corpus generation and shared via read-only OS mappings/read-only database access; no per-agent or duplicate per-worker source parsing is permitted.
- **CORPUS-004 — No source execution:** Indexing parses structured content/AST and never imports/executes upstream scripts or install hooks. Corpus disclosure remains consistent with current search-limit and safety language.
- **LEGAL-001 — Complete redistribution pack:** Include all Armory/upstream/runtime/native license notices and source/offer material. Preserve APTS CC BY-SA and Impacket-specific obligations explicitly.
- **LEGAL-002 — Default corpus policy:** Exclude optional AGPL signatures until deliberately approved with source/notice obligations. Exclude any file/record that lacks redistribution clearance or has uncertain private-data status rather than silently bundling it.
- **LEGAL-003 — Source-context retention:** Preserve attribution, caveat and review/expiry metadata for detection/corpus content. Stale IOCs are never represented as current threat intelligence or permission to target any address.

### Dormancy and state

- **DORM-001 — No resident behavior:** Installation and ordinary update create no service, scheduled task, startup item, listener, daemon, agent, updater, target traffic or autonomous C2/tunnel. Only explicit jet-ski request launches Armory.
- **DORM-002 — Write-free child startup:** Launch, MCP initialize and `tools/list` create no mutable state, job workers, corpus caches, authorization key, logs, DNS requests or worker processes.
- **DORM-003 — Event-driven inactivity:** Waiting blocks on stdio/events, exits after configured inactivity and uses no status/keepalive/poll loop when no work is active.
- **DORM-004 — Bounded lifecycle:** Parent death/stdin EOF shuts down the broker and its descendants. Cancellation and graceful/forced termination deadlines apply at every role boundary.
- **STATE-001 — Explicit profile:** Default jet-ski state is bounded ephemeral per-user session storage activated only by a stateful request; persistent retention is a named opt-in profile with independent workspace ownership and deletion policy.
- **STATE-002 — Stable trusted principal:** Replace stdio-random owner authorization with `(workspace_id, principal_id)` and explicit visibility. Model/transport IDs cannot choose this context.
- **STATE-003 — Partition writer:** One typed bounded writer per shard/partition owns mutations and publishes committed monotonic events. Request handlers never hold a global DB lock while executing or waiting.
- **STATE-004 — Bounded artifact persistence:** Hash/size metadata is committed once; results have a small inline representation or bounded artifact reference, streaming cursors and explicit quota/retention behavior. Incomplete writes are not published.
- **STATE-005 — Request idempotency:** Persistent work has a workspace/principal-scoped idempotency key and exactly one terminal transition. Reconnect/retry never silently duplicates it.

### Concurrency and throughput architecture

- **SCALE-001 — Fixed top-level topology:** The same installed binary may run bounded broker/adapter-worker roles, but no logical-agent-to-process or logical-agent-to-MCP-session mapping is allowed.
- **SCALE-002 — Concurrent request correlation:** Support multiplexed out-of-order stdio MCP requests using request IDs and bounded pending maps, with independent deadline/cancellation. Do not globally serialize all agent calls behind one handler mutex.
- **SCALE-003 — Two-sided admission:** Both consumer and Armory limit pending requests, per-class active lanes, queue capacity, per-principal fairness and workspace quotas. Queue-full/admission rejection happens before resource/state creation.
- **SCALE-004 — Bounded initial profiles:** Start at 1 broker/20 agents, 2/30 and 8/600 logical agents, with the per-broker Section 3.4 profile caps. They are configuration ceilings, not performance guarantees or permission to ignore host budgets.
- **SCALE-005 — No completion polling:** Return terminal outcomes through original pending calls/progress or an event-cursor blocking await. Do not require consumers to repeatedly call `armory_job_get`.
- **SCALE-006 — Event-driven catalog:** One discovery snapshot per broker generation, hashed equality across a pool, atomic publication and turn-level version pinning. Never poll `tools/list` per agent.
- **SCALE-007 — Bounded execution processes:** Offline adapters use fixed cancellable process lanes; QuickJS uses fixed one-shot workers, preserving 200 KB source, 64 MB context, 256 KB stack, 80 host calls, 8-second default/10-second maximum and bounded host messages.
- **SCALE-008 — Cancellation terminates work:** Cancellation removes queued work and terminates running child-based work after the grace deadline. Thread cancellation or returning an error must not be represented as physical cancellation.
- **SCALE-009 — Resource envelopes:** Explicit defaults include 8 pending MCP requests per logical agent, 1 running/1 queued heavy request per agent, 1 MiB maximum MCP frame, 64 KiB inline Armory result, 64 KiB broker stderr and 10 MB artifacts. Host budgets can tighten these ceilings.
- **SCALE-010 — Control priority:** Cancellation, terminal completion, initialization/ping, tool discovery and shutdown have separate reserved capacity so CPU-heavy or queued jobs cannot starve control traffic.
- **SCALE-011 — Direct-calls-first:** Normal jet-ski use invokes typed capabilities directly rather than placing each independent call inside QuickJS. Code mode is the bounded composition option; its host wait uses the same event-driven scheduler and never `jobs.get` loops.

### Network and capability truth

- **NET-001 — Stdio only for jet-ski:** No listening transport, inbound network service or optional network multiplexing path is opened in the managed profile. Existing authenticated loopback WebSocket remains only a separately explicit developer/operator mode.
- **NET-002 — No default egress:** Idle and offline requests perform no downloads, DNS lookups, template updates or target connections. Caller-gated `engage` alone does not open egress and makes target authorization explicit.
- **NET-003 — Execution readiness remains truthful:** `nuclei.web_scan` continues to refuse until an authorized externally contained scanner exists. Planner results are bounded platform-labelled recipes, not evidence that Nuclei or templates are installed.
- **NET-004 — Target authority:** Any future executor preserves signed single-use exact target/capability/DNS/expiry authorization, now additionally bound to principal/workspace and policy generation. Egress containment is outside the packaged offline binary.

### Release trust and operations

- **REL-001 — Supported signing:** Windows final executables receive Authenticode signing with trusted timestamping. macOS final executables receive Developer ID signing and hardened runtime before Apple notarization and stapling. Embedded native components/helpers are explicitly covered or appropriately nested signed where the freeze process requires it.
- **REL-002 — Artifact intrinsics:** No UPX, obfuscation, secondary embedded executable download, dynamic signature replacement or concealment of runtime/worker behavior. Post-sign binary mutation is prohibited.
- **REL-003 — Release record:** Publish final binary/corpus digests, SBOM, dependency locks, source commit/corpus revisions, platform matrix, build provenance and human-readable runtime/process/network/extraction/state documentation alongside each release.
- **REL-004 — No silent update path:** Default install has no updater or network acquisition. Any later updater is separately approved, uses signed immutable versioned artifacts, atomic handoff and rollback without changing the contract of current requests.
- **REL-005 — Conventional CrowdStrike posture:** No endpoint-security bypass/tamper or evasion logic. Vendor false-positive submission or ordinary remediation is required if a released artifact is flagged; never require exclusions or security-service disablement.
- **REL-006 — Installation choice:** User-approved install/uninstall operations are explicit and do not auto-start Armory. Per-user install is the default; machine-wide enterprise install is separately specified and does not introduce per-agent privileged children.

### Consumer contract

- **JET-001 — Existing-client awareness:** Native Antigravity integration uses its confirmed official-Go-SDK MCP manager/local connector/discovery/call path. The lack of a client is asserted only for stage 13/current orchestrator, not jet-ski's recovered product as a whole.
- **JET-002 — One stable descriptor:** `armory.mcp-stdio-child/v1` binds exact native artifacts and versions to command/args/cwd/env/timeouts and schema policy. Never expose arbitrary command strings or credentials to the model.
- **JET-003 — No repository coupling:** Armory does not import jet-ski recovered/internal packages or run its harness/disassembly/reconstitution. This plan creates no files under `../jet-ski`.
- **JET-004 — Versioned discovery and policy:** Immutable tool descriptors, pinned generations, request-review classes, trusted workspace/principal routing, idempotency, cancellation and bounded shutdown are mandatory consumer obligations.
- **JET-005 — Reconstitution containment:** A future stage-13/orchestrator client uses the official Go MCP SDK and a bounded manager/provider seam, not hand-rolled JSON-RPC, an assumed `CallMcpTool` RPC or `run_command` proxy. The existing permissive unknown-tool policy must not automatically admit Armory actions.
- **JET-006 — Global definition, local projection:** Armory publishes immutable capability/skill definitions once; the consumer scopes each agent/workspace/turn to an explicit view. Global catalog presence is never treated as an access grant.
- **JET-007 — Explicit child inheritance:** Parent-to-subagent propagation uses explicit `inherit` / `none` / `override` for skills and MCP configuration plus optional explicit tool lists; do not copy the orchestrator's full tool surface by default. Native-swarm, teamwork, dynamic-workflow, and remote-member behavior are specified separately.
- **JET-008 — Remote members resolve locally:** Remote swarm members load local MCP/skill configuration, credentials, and policy; the swarm board does not carry global definitions or secrets.
- **JET-009 — Skill is not a grant:** A skill or its `allowed_tools` hint never bypasses tool enablement, workspace trust, principal scope, or approval policy. Discovery and invocation use the same admission predicate.

### Skill and policy flow

- **SKILL-001 — Declarative manifest:** A drop-in skill is an allowlisted manifest (id/version, description, trigger/when-to-use text, examples, input schema, secrets references, declarative binding, limits) with optional documentation. No arbitrary code runs by default.
- **SKILL-002 — Approved scopes only:** Load skills from packaged/global/personal/plugin scopes and, only for trusted workspaces, workspace scope. Reject duplicates, schema errors, unsafe paths, and unauthorized binding types at load; preserve shadowing/precedence explicitly.
- **SKILL-003 — Secrets by reference:** Skill manifests reference credentials (environment/keychain names); secrets are resolved at execution time and never appear in manifests, prompts, tool schemas, results, or logs.
- **SKILL-004 — Generation and reload:** A skill load/update produces an immutable catalog generation. Consumers discover once per generation and receive a one-time `tools/list` change notification; no per-agent polling.
- **SKILL-005 — Policy-bound execution:** Telephony and other network skills declare risk, target kind, and authorization requirements (for example a `phone_number` target bound to an exact number) and are subject to rate/spend limits and external egress containment where applicable.
- **POLICY-001 — Layered gates:** Enforce admin enablement/allowlist, plugin/skill trust, workspace trust, server/tool enablement and visibility, per-agent scope, and action approval as separate controls.
- **POLICY-002 — Same discovery/invocation predicate:** Compute the effective policy once per agent/turn and apply the identical predicate to `tools/list` and `tools/call`; unknown/unclassified tools deny by default.
- **POLICY-003 — Permission scope propagation:** Document exactly which permission grants, workspace roots, and skill selections flow to children (inherit/none/override) and which remain conversation-local; never infer blanket inheritance.

## 8. Engineering implementation plan

The following stages are source/build/release engineering, not testing or verification stages. No acceptance-test or benchmark program is introduced by this revision.

### Stage A — Freeze contracts and release inputs

**Requirements:** PKG-001–003, CORPUS-001–004, LEGAL-001–003, JET-001–005.

**Source surfaces:** new `src/armory/packaging/`, `resources/`, `release/` specification/build modules; `pyproject.toml` release dependency sets; `docs/`.

1. Record target environments and explicit platform constraints, including Python/native ABI choices and builder provenance.
2. Define versioned `armory.corpus-snapshot/v1`, resource-access interfaces, the `armory.mcp-stdio-child/v1` descriptor, process roles, trusted request metadata and job ownership fields.
3. Pin recursive Python/native dependency artifacts per target and the selected CPython runtime toolchain; choose native freeze architecture initially from PyInstaller onefile versus Nuitka through a narrowly scoped build feasibility spike.
4. Write explicit corpus and notice allowlists. Produce canonical corpus/archive/index input metadata without pulling unrelated checkout trees.
5. Define the private worker protocol and capability/read/query schedule classes before editing the transport or adapters.

**Outputs:** versioned schemas, per-platform dependency locks, corpus recipe/notice manifest, protocol and data ownership definitions, selected build tool specification.

**Dependency:** approved corpus licensing/target policy; no jet-ski implementation dependency.

### Stage B — Resource roots, packaged snapshot and read-only content

**Requirements:** PKG-004–005, CORPUS-001–004, LEGAL-001–003, NET-003.

**Source surfaces:** `cli.py`, `registry.py`, `models.py`, `adapters/offline.py`, `adapters/inspect.py`, `adapters/nuclei.py`, new native resource/cache/path modules.

1. Introduce explicit `DevelopmentResourceProvider` and `PackagedResourceProvider`. Development retains explicit checkout resolution; packaged mode never scans ancestors or adjacent projects.
2. Port registry provenance/readiness to the immutable snapshot manifest. Remove runtime `.git` assumptions from packaged metadata while retaining source URL/commit declarations from the lock.
3. Implement corpus/index extraction/atomic publication, identity validation and safe read-only per-generation opening.
4. Refactor repository-backed adapters onto the shared immutable read/query interface or equivalently normalized immutable corpus paths; remove shard-local per-request source-cache duplication.
5. Move structural/project inspection inputs to the declared manifest/inventory representation rather than copying full application trees. Keep external executable/data requirements explicitly unavailable unless separately authorized.

**Outputs:** read-only corpus builder/materializer/index, native path abstraction, packaged catalog/query data provider.

**Dependency:** Stage A schemas and release-cleared corpus.

### Stage C — Windows/macOS primitives and private process roles

**Requirements:** PLATFORM-001–003, DORM-004, SCALE-007–008, PKG-001.

**Source surfaces:** new `platform/security.py` equivalents split by native backends, `process/`, private entry point, `sandbox.py`, `quickjs_worker.py`.

1. Implement same-executable role dispatch and private handshake with minimal environment and dedicated descriptors/handles.
2. Add native process-tree ownership, cancellation, timeout and reap/Job Object handling. Replace POSIX-only `killpg` paths with native implementations on both platforms.
3. Convert QuickJS parent-child protocol to the private worker role and retain all source/time/memory/host-call/message limits.
4. Build native restricted filesystem/ACL/reparse-point modules and atomic state/corpus publication on both platforms.
5. Introduce bounded adapter worker role with explicit request/result schema and read-only corpus access; do not emulate termination through Python thread timeouts.

**Outputs:** private same-executable worker orchestration, native security/process modules, platform-aware private state handling.

**Dependency:** Stage A process protocol; Stage B resource roots.

### Stage D — Dormancy, bounded execution and event-driven completion

**Requirements:** DORM-001–004, STATE-001–005, SCALE-001–011, NET-001–004.

**Source surfaces:** `service.py`, `cli.py`, `api.py`, `jobs.py`, `storage.py`, `policy.py`, new admission/scheduler/event modules.

1. Refactor service creation into lazy static metadata, corpus, scheduler, state and worker components. Keep the ordinary stdio loop blocked when idle and skip database/key/worker creation on startup.
2. Replace the two-worker nested-thread job machinery with separate bounded classes: control/read, adapter processes, QuickJS one-shot workers and partition state writer. Add bounded queues, fair per-principal admission and overload responses before resource creation.
3. Move trusted request metadata into an authenticated broker/session request context; change models, storage and authorization to workspace/principal/partition-aware ownership.
4. Implement pending-call completion futures and progress/lifecycle events with monotonic sequences, idempotent state transitions and reconnect-aware blocking await. Make normal job completion independent of repeated `jobs.get`.
5. Partition mutable DB/artifacts by broker and implement a single bounded writer with grouped lifecycle transactions, once-computed artifact metadata and streamed bounded artifact results.
6. Connect request cancellation/timeouts to queued cancellation and native worker process termination. Enforce per-request/per-workspace budgets and deadline expiry while queued.
7. Keep default network behavior unchanged: stdio-only, no unrequested target egress and truthful refusal for gated scanning.

**Outputs:** dormant lazy service, bounded broker schedule/admission, event-backed completion, partitioned state store with stable ownership.

**Dependency:** Stages B and C.

### Stage E — Native self-contained artifact and release composition

**Requirements:** PKG-001–005, PLATFORM-001–003, LEGAL-001–003, REL-001–006.

**Source surfaces:** native build specifications, release pipeline, corpus/index archive builder, dependency lock release inputs, release notices/SBOM/provenance manifests.

1. Add native build specifications with explicit hidden imports for dynamic MCP transports, QuickJS worker, native Pydantic/RPDS/crypto dependencies, SQLite, Python runtime/stdlib and the embedded corpus/manifest/notices.
2. Build each target in its native release builder from only locked/staged inputs. Use no development `.venv`, local state, sibling-clone glob or credentials.
3. Add Windows Authenticode signing/trusted timestamping and macOS hardened-runtime Developer ID signing/notarization/stapling through protected release-signing steps. Credentials stay in the signing infrastructure, not the workspace or artifact.
4. Emit final binary hashes, SBOM, source/corpus/build provenance, target/platform/compatibility manifest, no-auto-start declaration, known runtime extraction/process behavior and corresponding-source/license material.
5. Implement ordinary per-user deployment metadata that produces the absolute-path launch descriptor without searching the environment. No startup service, update task or auto-acquisition path is added.
6. Use normal software-vendor false-positive/remediation channels for endpoint-security concerns, never CrowdStrike bypass code.

**Outputs:** signed/notarized `armory-mcp.exe` and `armory-mcp`, release-matching source/provenance/notice pack and launch provider metadata.

**Dependency:** Stages A–D; release signing credentials and approved redistribution corpus.

### Stage F — jet-ski binding and high-fanout adapter specifications

**Requirements:** JET-001–009, POLICY-001–003, SCALE-001–006, SCALE-009–010, DORM-001–004.

**Armory deliverable:** a language-neutral reference contract and bounded deployment/provider behavior. Consumer-side work is enumerated for jet-ski, not performed by editing its repository.

1. Map `armory.mcp-stdio-child/v1` into native Antigravity `McpServerSpec` using its real local connector and discovered-tool provider, not a new public generic MCP-call RPC.
2. Define the consumer supervisor's workspace/root-set/shard pool keys, multiplexed request-ID tables, bounded per-class admission and stable job principal/partition routing.
3. Specify immutable discovered-schema generation, same-generation barrier across brokers, atomic tool registry replacement and per-turn version pinning.
4. Specify explicit per-tool policy/approval and sensitive-result redaction; MCP-capable native Antigravity policy is not replaced with the reconstituted unknown-tool allow path.
5. Specify the global-definition/local-projection model: admin enablement, allowlist, plugin/skill trust, workspace trust, server/tool enablement and visibility, per-agent scope, and action approval as separate gates; apply the same predicate at `tools/list` and `tools/call`.
6. Define explicit parent-to-child inheritance (`inherit` / `none` / `override`, optional tool lists) for MCP servers and skills across teamwork/subagents, native swarm, dynamic workflows, and remote members; remote members resolve local configuration and never receive manager state or secrets over the board.
7. For `13-reconstituted`/`orchestrator`, use official Go MCP SDK connectors/sessions and add the missing schema-aware tool registry, workspace trust, request policy and graceful server/child lifecycle. Preserve per-conversation serialization and separate logical workspace contexts rather than a mutable global registry workspace.
8. Use the recovered sixteen-child invocation batches as logical fan-out input, but keep current 128-agent-per-hub caps and partition additional logical agents (for example, eight approximately 75-agent partitions for 600). Never convert these counts directly into Armory processes.
9. Define launch/refresh/disconnect semantics where new generations drain or explicitly cancel old requests, no late result crosses a generation boundary, and every exit reaps the complete tree.

**Outputs:** standardized native-binding contract, bounded supervisor design, stage-13 implementation requirements and orchestrator-partition mapping.

**Dependency:** Stage E artifact contract and deployable signed binaries; consumer approval and implementation are separate.

### Stage G — Scope-controlled release increments

**Requirements:** REL-004 and separate explicit amendments to this plan.

The initial release includes self-contained offline Armory, code mode, truthful metadata/plans, bounded event-driven MCP consumption and dormancy. It contains no live scanner/templates, automatic updater, C2/implant, tunnel, remote target acquisition, Intel Mac claim or consumer deployment to 600 agents.

Later increments are individually approved:

- Nuclei Linux/macOS/Windows executor with reviewed executable/template artifacts and externally enforced scoped egress.
- Signed immutable corpus refresh distribution with versioned compatibility and explicit retention/rollback policy.
- Durable cross-restart job retrieval with stable trusted principal/capability policy.
- Intel macOS native slice/artifact and any additional OS architectures.
- Fleet rollout through jet-ski's existing MCP manager or new bounded orchestrator adapters, without changing Armory's one-binary composition.

## 9. Operational, security and ownership boundaries

### Runtime and process disclosure

A release's security-facing documentation explicitly lists the top-level child, worker children, private IPC, native extraction, immutable corpus/cache, state/artifact paths, normal no-network behavior and explicitly authorized target/network functionality. No hidden service, listener, helper download or endpoint-security exception is part of design. Normal inspection by CrowdStrike is expected; the software does nothing intended to hide its process tree or behavior from it.

### Sensitive data and authorization

Workspace/local logs supplied for searches are private request inputs. Do not place them or receipts/secrets in system prompts, tool names/descriptions, stderr, process arguments or general jet-ski trajectories. Bounded results and per-user state are protected by native ownership controls. No result is labelled a verified vulnerability, foothold or authorization just because a corpus rule matched.

Principal/workspace/policy identities are trusted infrastructure metadata, distinct from free-form agent descriptions and model arguments. A native board actor ID, MCP connection, conversation, remote member and job are never merged into one security principal.

### Dependency and rollout containment

This packaging work may change Armory's build/release, runtime resource and lifecycle implementation substantially. It must not require cleaning `../jet-ski`, adopting its internal recovered Go namespace, installing a native Antigravity app helper inside Armory, exposing a general inbound listener or launching through its shell command tool.

The first usable boundary is the existing native Antigravity MCP manager/connector path backed by the small Armory launch descriptor. The separate stage-13 implementation problem remains explicit. In neither case is an alleged absence of MCP in shipped Antigravity used as the basis for architecture.

## 10. Explicit non-goals for the initial release

- A literal executable that runs unchanged on macOS and Windows.
- A universal guarantee of non-detection by CrowdStrike or any other sensor.
- Any attempt to evade, hide from or alter CrowdStrike.
- One child process per agent or 600 simultaneously executing heavyweight jobs.
- Any benchmark, throughput or deterministic success claim established by this document.
- A replacement for the existing native Antigravity MCP client.
- Modification or rehabilitation of the entire `../jet-ski` repository.
- Live scanning, target acquisition, templates, C2, tunnels or persistent implants.
- Automatic downloads, auto-updates, startup services, auto-index updates or background activity.
- Tests, verification methodology, test cases, benchmark plans or acceptance-test phases (intentionally deferred).
- A fleet-global MCP manager or shared credential/skill store across machines; global means catalog/installation scope, with per-agent/workspace scoped views and local-first remote members.
- Unrestricted skill-to-tool grants; a skill manifest or `allowed_tools` hint is never an authorization bypass.

## 11. Design completion boundary

This plan is complete when its schemas, paths, lifecycle, ownership model, bounded concurrency model and staged source/release work can be implemented without discovering a second hidden architecture task. It does not authorize implementation yet.

The intended next engineering artifact is the Stage A set of executable configuration schemas/locks and source-change specifications. It is not another prose meta-plan. Production implementation starts only after the owner provides that direction and resolves release/legal inputs where required.
