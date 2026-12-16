# Battle Mode — best-of-N parallel execution

Recovered from `language_server` (**[OBS]** unless marked). This closes the
"under-developed" flag from GAP-AUDIT §1.

---

## 1. What it is

**Best-of-N.** The binary says so directly:

> `cannot start best-of-N mode`

N **arms** attempt the same task in parallel, each in its own forked workspace
and its own conversation; one wins and is merged back. The user-facing nudge is
config-driven:

```
"battle-winner-survey-percent": 50,
"best-of-nudge-dismiss-cooldown-days": 10,
"best-of-nudge-length-threshold": 150,
```

i.e. prompts longer than **150** units nudge toward best-of-N, dismissible for
**10** days, and **50%** of winners are surveyed afterwards.

---

## 2. Configuration is tiny

```
BattleModeConfig { 1 optional int32 max_turns }
```

One field: a per-arm turn cap. Everything else is derived —
`adjustCascadeConfigForBattleMode` rewrites the cascade config for the run, and
`BattleModePinnedModel` pins the model (see `EndBattleModeResponse.winning_model`,
typed `exa.codeium_common_pb.Model`).

---

## 3. Lifecycle (`cortex.(*CascadeManager)`)

| Phase | Methods |
|---|---|
| Preconditions | `EnsureBattleModePreconditions`, `ValidateBattleMode`, `setupBattleMode` |
| Start | `StartBattleMode`, `forkConversationForBattleMode`, `forkTrajectoryForBattleMode` |
| Provision | `prepareBattleModeForks`, `prepareBattleModeWorkspaces`, `partitionBattleModeWorkspaces`, `remountBattleModeOverlays` |
| Run | arms execute; `OnBattleModeInfosChanged` streams state |
| Eliminate | `EliminateBattleModeArm` (per-arm) |
| End | `EndBattleMode` → `endBattleModeInternal` |
| Merge | `applyBattleModeWinner`, `promoteBattleModeWorktree`, `mergeBattleModeWorkspaces`, `mergeBattleModeConversation` |
| Discard | `discardWinnerWorkspaces` (non-winners) |
| Cleanup | `cleanupBattleMode`, `finalizeBattleModeMetadata` |

End request/response, verbatim from the descriptor:

```
EndBattleModeRequest  { 1 winner_conversation_id, 2 merge_strategy,
                        3 end_type, 4 source_conversation_id,
                        5 force_stop_running }
EndBattleModeResponse { 1 main_conversation_id, 2 error, 3 winning_model }
```

**`BattleEndType`** — how a battle terminates:
`WINNER`, `TIE`, `KILL`, `SKIP`, `REFERENCE`, `START_ERROR`, `UNSPECIFIED`

**`MergeStrategy`** — what happens to the winner's work:
`SAFE_MERGE`, `MERGE_WITH_CONFLICTS`, `OVERWRITE`, `DISCARD`, `UNSPECIFIED`

**`EndBattleModeError`** — why it refused to end:
`ALREADY_ENDED`, `ALREADY_ELIMINATED`, `MERGE_BACK_FAILED`,
`SUBAGENTS_RUNNING`, `BACKGROUND_TASKS_RUNNING`, `TRAJECTORY_RUNNING`, `OTHER`

So ending a battle is **gated**: it will not finish while subagents, background
tasks or a trajectory are still running. `force_stop_running` overrides.

---

## 4. Workspace forking — `cortex/battleworkspace`

This is the real machinery. Three fork strategies behind a resolver:

```
Resolver{ ForPathAndStrategy, citcForker, preferGitOverlay, useOverlay, NewResolver }
  ├─ gitForker    { Fork, MergeBack, Finalize, CaptureBase, MaxForks,
  │                applyWinnerPreservingState, repoRootLocalPath }
  ├─ citcForker   (Google Citc = Clients-in-the-Cloud)
  └─ unsupportedForker { Fork, MergeBack, Finalize, MaxForks, err }
```

`realGitOps` — 25 operations including `CaptureUncommittedState`,
`ApplyUncommittedState`, `GenerateCommittedDiffFromBase`,
`GenerateFullDiffFromBase`, `GetBattleBaseRef` / `SetBattleBaseRef`,
`StashPushIncludeUntracked` / `StashPop`, `ResetAndClean`, `MergeBase`,
`IsAncestor`, `IsConflictError`, `CloneLocalRepo`, `CheckoutTarget`,
`MaybeRemoveGitClone`, `WorkingTreeClean`.

On-disk:
- `BattleClonesBaseDir` — `battle-clones/`
- `removeBattleClone`, `removeOverlayFork`
- `refs/battle/base` — a dedicated git ref for the battle base
- `battle-patch-*.patch` — patch exchange
- `WithTTLSeconds`, `WithBase`, `WithSourceWorkspaceNames`
- `CITC_CLONE_STRATEGY_{RPC, VCS_FULL}` — how a Citc clone is taken

`applyWinnerPreservingState` is the merge primitive: the winner's diff is applied
**while preserving uncommitted state**. Log string confirms the mechanism:
`battle: pre-merge stash`.

Latency metrics per phase: `clone_workspaces_latency_ms`,
`slowest_arm_fork_latency_ms`, `merge_workspaces_latency_ms`,
`snapshot_refresh_latency_ms`, `START_BATTLE_MODE_LATENCY`,
`END_BATTLE_MODE_LATENCY`.

---

## 5. Path isolation — `cortex/battlemode`

```
WrapModelAPIWithReplacer
modelAPIClientWrapper{ Generate, ClassifyError, Unwrap }
AllowedPaths · Replacements · resolveSymlinks · uriToCleanPath
```

Battle Mode wraps the model API client with a **path replacer**: each arm's model
requests have workspace paths rewritten to that arm's clone. So the model sees a
consistent per-arm view and cannot accidentally reference a sibling's tree.
`AllowedPaths` bounds what may be rewritten; `resolveSymlinks` prevents a symlink
from escaping the rewrite.

---

## 6. Isolation rules (verbatim)

> `Battle Mode arms cannot read the parent or a sibling arm's conversation data.`
> `custom agents are not enabled in Battle Mode`
> `cannot send message: there is an ongoing battle in this conversation`
> `failed to read battle base ref; workspace may not be a Battle Mode clone`

And hooks are aware: `HookArgsCommon.is_battle_mode` (proto field 7) plus
`battle_mode_tool_args_is_the_first_pre_tool_hook` — the tool-args check runs as
the **first** pre-tool hook, so arm isolation is enforced before anything else.

`battle_mode_tool_args` also appears as a telemetry field
(`upsert battle mode info %d`, `RecordBattleModeMetadata`,
`battle_mode_metadata.pb`).

---

## 7. Auto-trigger

```
DetectBattleModeAutoTrigger / handleDetectBattleModeAutoTrigger
DetectBattleModeAutoTriggerRequest / ...Response
autoTriggerBattle: negative targetN %d
lastBattleModeAutoTriggerTimestamp
```

There is a detector that decides whether a task warrants best-of-N and can start
it automatically, with a **target N** (hence the `targetN` validation error) and a
last-trigger timestamp to avoid repeat nudges. Combined with
`best-of-nudge-length-threshold: 150`, the trigger is prompt-length driven.

Flags: `enable-battle-mode-custom-agents` (default `true`), and
`adjustCascadeConfigForBattleMode` applies per-battle config.

---

## 8. Diagram

```mermaid
flowchart TD
  A["task"] --> B{"DetectBattleModeAutoTrigger<br/>targetN"}
  B -->|"best-of-N"| C["StartBattleMode<br/>prepareBattleModeForks"]
  C --> D["battleworkspace.Resolver"]
  D --> E1["gitForker"]
  D --> E2["citcForker"]
  E1 --> F["arm 1..N<br/>refs/battle/base<br/>battle-clones/"]
  E2 --> F
  F --> G["WrapModelAPIWithReplacer<br/>(path rewrite per arm)"]
  G --> H["arms run, isolated<br/>max_turns per BattleModeConfig"]
  H --> I["EliminateBattleModeArm"]
  I --> J{"EndBattleMode"}
  J -->|"end_type=WINNER"| K["applyBattleModeWinner<br/>applyWinnerPreservingState"]
  J -->|"TIE / KILL / SKIP / REFERENCE"| L["no merge"]
  K --> M["mergeStrategy<br/>SAFE_MERGE | MERGE_WITH_CONFLICTS |<br/>OVERWRITE | DISCARD"]
  M --> N["discardWinnerWorkspaces<br/>cleanupBattleMode"]
```

---

## 9. What this means for IT

1. **N× the workspace footprint and N× the inference spend.** Each arm clones the
   repo (`CloneLocalRepo`, `battle-clones/`) and runs its own conversation. Cost
   is multiplicative. `slowest_arm_fork_latency_ms` and `clone_workspaces_latency_ms`
   are the metrics to watch.
2. **Disk churn.** `BattleClonesBaseDir`, `battle-patch-*.patch`, overlays, and
   `WithTTLSeconds` (a TTL on clones). Verify the TTL so clones don't accumulate.
3. **Ending a battle is not instant** — it is refused while subagents, background
   tasks or a trajectory are running (`SUBAGENTS_RUNNING`, `BACKGROUND_TASKS_RUNNING`,
   `TRAJECTORY_RUNNING`), unless `force_stop_running`.
4. **Isolation is genuine but bounded** — arms cannot read parent/sibling
   conversation data, and path rewriting is enforced as the first pre-tool hook.
   But the arms share the host: `CloneLocalRepo` clones onto local disk.
5. **It can start itself.** `DetectBattleModeAutoTrigger` + `targetN` +
   `best-of-nudge-length-threshold`. If you do not want self-initiated N× runs,
   look for the disable flag around `enable-battle-mode-custom-agents` and the
   auto-trigger; `admincontrols`/`adjustCascadeConfigForBattleMode` is where I
   would expect it, though I did not find an explicit `disableBattleMode` symbol.
6. **Winner survey**: 50% of winners are surveyed (`battle-winner-survey-percent`),
   which is another telemetry path (`finalizeBattleModeMetadata`).

---

## 10. Open items

- The exact `targetN` default and the auto-trigger predicate are not recovered
  (the detector's thresholds live in config/flags, not in the binary as constants).
- `MaxForks` is a per-forker cap; its value is not in the binary.
- Whether `enable-battle-mode-custom-agents: true` is the only relevant flag, or
  there is a separate master switch, is unconfirmed.
- `BattleModePinnedModel` — pinned per-arm or globally — is not resolved.
