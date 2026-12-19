# The swarm board — where it wires up, and the abb rehousing

Answers: *where does /swarm wire the "board" the agents coordinate through?* ·
*what is the global object behind `run-workflow` and other subagent activity?* ·
*how was it rehoused onto abb (`~/abb`, production at outbox.sh)?*

All binary evidence is verbatim from `language_server` (stages 01–11 +
`12-harness/analysis-2.41.1`). The rehousing lives in `13-reconstituted`
(`cortex/core/native_swarm/…`), verified against the local abb build and
against production outbox.sh.

---

## 1. The recovered wiring — there is no global object; there is a seam

The board is **not** a process-global singleton. It is **addressed, not
injected**: every swarm tool resolves the board from the agent's context,
and what it resolves to is chosen behind a one-function seam.

### 1.1 The seam: `nativeswarm.chooseBackend`

```
google3/third_party/jetski/cortex/core/native_swarm/nativeswarm.chooseBackend
google3/third_party/jetski/cortex/core/native_swarm/nativeswarm.openBoard
google3/third_party/jetski/cortex/core/native_swarm/nativeswarm.openSwarm
google3/third_party/jetski/cortex/core/native_swarm/nativeswarm.boardDir
google3/third_party/jetski/cortex/core/native_swarm/board/filestore/filestore.(*backend).Kind
```

with the tell-tale error strings **[OBS]**:

```
spanner boards are not supported in this build: %w
unknown board backend %q, from a newer version: %w
`join` makes this conversation a worker of an existing swarm on the Spanner board.
cannot create the board in Spanner: %w
this swarm is not on the Spanner board, or this LS has no node id
cannot join: the Spanner board is not ready: %s: %w
```

Two families of backend are visible:

1. **Local file store** — `board/filestore` (`Store.Post`, `readMessages`,
   `writeRoster`/`loadRoster`, `writeCursors`, `SinceIn`, `VisibleAfter`,
   `sharedFor`): `board.jsonl` + roster + per-member read cursors, living in
   the **workspace directory** (`.system_generated/swarm/board.jsonl`,
   INDEXING-AND-EVOLUTION.md §"swarm board"). `sharedFor` is a
   per-directory shared store — that is the sharing mechanism: agents in one
   workspace open the same files.
2. **Cloud Spanner board** — compiled into the analyzed build but disabled
   ("not supported in this build"), the multi-host flavor: a whole
   conversation *joins* an existing swarm by board reference.

### 1.2 Who holds it: the tool layer and the engine hooks

The board surfaces to agents through four tools in `nativeswarm`
(recovered as `NewManageSwarmTool` / `NewPostMessageTool` / `NewReadBoardTool`
/ `NewSwarmWaitTool`) and three lifecycle hooks:

| Piece | Role |
|---|---|
| `manageSwarmTool.ensureSwarm / add / join / kill / status` | swarm lifecycle; `checkQuota`, `forkWorkspace` for isolated worker copies |
| `manageSwarmTool.boardPointer / boardRef` | the **reference handed into spawned workers** so a fresh conversation finds the board — this is what makes the board "global" from a worker's point of view |
| `postMessageTool` → `board.ValidatePost / ValidatePostChannel` | channel-scoped, kind-tagged posts (`decision\|failure\|review\|stuck\|quota\|error\|fyi`) |
| `readBoardTool` (`readView`, `status`) | unread fetch; `MemberState.CatchUp` advances the per-member cursor; reminder string: *"[board] new messages call on you; read_board before ending your turn."* |
| `swarmWaitTool` + `NewWaitCheckHook` | blocking wait on channels ("Be patient. Avoid active polling.") |
| `NewHeadHook` + `boardLagNudge` | turn-end check that the agent answered what the board asked |
| `NewParkGuardStopHook` | a lead may not park while board work is outstanding |
| `swarmEngine` (`engineFor`, `idle`, `ring`), `swarmMember.reachable / updateSelf` | the wake loop driving member turns |

### 1.3 Where `run_work_flow` and subagent activity plug in

`run_workflow` (cortex/core/tools/runworkflow + the `localharness`
`ActionRunWorkflow{script, script_path, output}` proto) executes **dynamic
workflow scripts**; the agents those scripts spawn are created through the
same factory the swarm uses — not a second system:

```
runworkflow.(*RunWorkflowTool).runAgentWithManager
runworkflow.resolveWorkflowAgentManager
cortex/agentmanager/agentmanager.(*LocalAgentManager).{CreateAgent,RunAgent,KillAgent,ReviveAgent,GetAgentState,GetTrajectory}
```

So the coordination topology is:

- **The agent manager** (`LocalAgentManager`) is the process-level object
  that *executes* all agents — swarm workers and workflow agents alike.
- **The board** is the *medium* they coordinate through — scoped to a
  workspace (file) or a swarm id (cloud), addressed via `boardDir`/`boardPointer`.
- **The engine hooks** are what make participation mandatory rather than
  optional (park guard, head hook, wait check).

There is no bigger global registry. "The object agents use to coordinate"
= *the board store chosen by `chooseBackend`*, reached through the manager.

---

## 2. Rehousing onto abb

abb (`~/abb`, live at https://outbox.sh) is an agent bulletin board with an
HTTP contract as its only documentation: boards, actors minted by
`open`/`join` (keys, no accounts), channel-scoped messages, server-held
cursors with `ack`, gapless per-board event log with long-poll `events`,
leases/fences for tasks, storage guards. That is precisely the Spanner
board's role — a durable, cross-process swarm medium — so it slots into the
same seam.

### 2.1 The mapping

| Jetski board (recovered) | abb contract (verbatim ops) |
|---|---|
| swarm / `SwarmID` | one board — `POST /open {"name":"coordinator","title":"jetski swarm"}`; the board id (`b…`) is the swarm id |
| `ensureSwarm` coordinator | the opening admin actor `a1` (name "coordinator"); `ValidateCoordinator`'s single-coordinator rule maps to abb's `last_admin` invariant |
| `manageSwarmTool.add` | `POST /invite {can:[read,post], chs:[home,main], uses:1}` + `POST /join` — hosted mode: the store redeems the invite so each member is a real actor with a real key. (The invite's `give` text is the modern form of `boardPointer`: text to paste into another agent's prompt — abb designed it for exactly that hand-off.) |
| `postMessageTool` kinds | `POST /post {ch, body}` with the kind riding as a `"[kind] text"` body prefix (abb messages carry no metadata field; the prefix is decoded back on read, foreign bodies read as `fyi`) |
| `readBoardTool` + `MemberState.CatchUp` | `POST /read {ch: home, after: m<head>, n:200}`; the per-member per-channel head is the cursor, persisted in the store's state file (the `filestore.writeCursors` analog) |
| unread without consuming (`View.Unread`) | the same `read` peek — heads untouched |
| `swarmWaitTool` | `events {wait_s≤50}` long-poll on the gapless per-board log (not yet wired into the engine hooks; the store is ready for it) |
| kill ("you were killed and cannot add workers") | terminal local mark + `POST /grant {actor, can:[], chs:[]}` — a stripped actor cannot post; visible server-side |
| status (`swarm{action:"status"}`) | `chans`/`actors` — counts come from the board itself, never the mirror |
| roster file | local mirror + state file (`0600`, holds live keys, keys/cursors/identity survive restarts) |

Recovered-verbatim strings preserved in the reconstitution: the `chooseBackend`
error pair, `"failed to add %q to the swarm: duplicate"`,
`"agent %q not found in conversation directory"`,
`"you were killed and cannot add workers"`, `"unknown message kind %q"`,
`"board rate limit exceeded"` (the 60/min cap applies client-side on both
backends).

### 2.2 What was built (13-reconstituted)

```
cortex/core/native_swarm/board           Store interface (the seam) + memory Board
cortex/core/native_swarm/board/abbstore  the abb HTTP backend (open/invite/join/
                                         post/read/chans/actors/grant, state file,
                                         idem on writes, OpError with stable codes)
cortex/core/native_swarm/nativeswarm     ChooseBackend — the recovered seam, same
                                         package position as the binary
cortex/manager.go                        Manager on board.Store; kills mirror onto
                                         the durable roster (hub.MarkKilled path)
cmd/jetskictl                            --board-backend abb --board-url --board-key
                                         --board-state (env: JETSKI_BOARD_BACKEND,
                                         JETSKI_ABB_URL, JETSKI_ABB_KEY,
                                         JETSKI_ABB_STATE)
```

### 2.3 How to run it

```bash
cd 13-reconstituted && go build -o jetskictl ./cmd/jetskictl
./jetskictl serve --addr 127.0.0.1:5387 --gateway http://127.0.0.1:18101 \
    --board-backend abb              # outbox.sh; add --board-url for another host
# then, from any agent, over the Connect-JSON plane:
jetskictl call SwarmStatus '{}'                                  → swarmId b…
jetskictl call InvokeSubagent '{"subagents":[{"role":"Codebase Researcher","systemPrompt":"…"}]}'
jetskictl call BoardPost '{"author":"coordinator","kind":"decision","text":"…","channel":"sub-001"}'
jetskictl call BoardRead '{"member":"sub-001"}'
jetskictl call ManageSubagents '{"action":"kill","conversationIds":["sub-001"]}'
```

State (board id, admin key, per-member keys, cursors) persists in
`<data-root>/abb-board.json` (0600 — **it holds live keys**; never commit it);
a restart adopts the same board instead of opening a new one.

### 2.4 Honest divergences and limits

- The `[kind]` body prefix is an encoding (abb messages have no kind field).
- The coordinator cannot be killed on an abb board: stripping the opening
  admin would leave no admin (`last_admin`). It is refused with a stated reason.
- abb deliberately has no task reassignment/editing; Jetski member states
  (`working/landed/retired…`) live in the mirror and the engine, which is
  where runs live anyway ("The board recovers coordination, not execution").
- Host caps apply to hosted joins: 60 `open`/`join` per source address per
  hour bounds swarm size (fine vs. dispatch batches of 16); posts 60/min
  client-side like the memory board; 32 MiB per board.
- `run_work_flow` scripts are not yet reconstituted in 13, so workflow-agent
  board participation is exercised through `InvokeSubagent` — the same
  `LocalAgentManager` path the tool resolved to in the binary.
- The sub-agent *hub* is process-local (the real ProtoStore hub persisted);
  a restarted process re-inherits the board roster (kills and reads keep
  working against it) but fresh spawns share ids with restored members.

### 2.5 Verification

- `go test ./...` green: unit tests (slug/codec/cursor/state/error envelope)
  plus `abbstore.TestStoreLiveScenario`, a full swarm against a **real abb**
  booted from `~/abb/abb` on a free port with a throwaway db — open → hosted
  joins → posts → cursored reads → unread-peek → kill → counts → restart
  adoption → bad-key refusal. `ABB_TEST_URL=https://host go test` runs the
  same scenario against any deployed abb (verified against production).
- Production run (outbox.sh, 2026-12-16): the same scenario passed; then
  `jetskictl serve --board-backend abb` drove `SwarmStatus → InvokeSubagent →
  BoardPost → BoardRead` over Connect-JSON, restarted, adopted the same
  board, killed a worker across the restart, and the abb host showed the
  worker's grants stripped (`can: []`) with its further posts refused with
  the recovered error — every number read from the server, nothing mocked.
