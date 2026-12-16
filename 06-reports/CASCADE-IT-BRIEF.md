# Cascade — Reverse-Engineering Brief for IT

**Scope:** the Cascade subsystem of `language_server` (Jetski) in `/Applications/Antigravity.app`, v2.32.1.
**Method:** Go pclntab symbol-graph recovery + embedded protobuf schema decode + `.rodata` constant extraction. 196,670 symbols / 8,726 packages recovered; ~150 `CascadeManager` methods recovered.
**Why this one:** Cascade is the unit that actually runs work and actually reaches the network. Everything else (Cortex, Jetbox, Battle Mode, Swarm) hangs off it.

---

## 0. Positioning — what Cascade is relative to the rest

| Component | What it is | IT relevance |
|---|---|---|
| **Cascade** | The conversation/execution manager. Owns the turn loop, the executor, workspaces, trajectories, forks, side-questions, sensitivity level, permissions, cost accounting. | **Primary.** This is the process that decides to run work and calls out. |
| **Cortex** | Cascade's execution engine: steps, tool calls, hooks, policy vetting, the model-API call path. | Secondary but **not optional to review** — Cortex is where egress physically happens (`jetski/model_api/backends/**`). Do not report Cortex as a separate product; report it as Cascade's engine. |
| **Jetski** | The codename for the whole binary (`language_server`). | Naming only. |
| **Jetbox** | Local key/value state store. See §5. | Low. Local persistence + permission grants. Worth a data-at-rest note, not a deep dive. |

---

## 1. CascadeManager — the recovered API (authoritative)

`google3/third_party/jetski/cortex/cortex.(*CascadeManager)` — ~150 methods. Grouped by responsibility:

### 1.1 Process & lifecycle
`New`, `Shutdown`, `WarmUpAgentProcess`, `createExecutor`, `loadExecutor`, `executeOne`, `processAgentExecution`, `ForceStopTree`, `KillAgent`, `MaybeReviveAgent`, `IsAllFullyIdle`, `IsQuiesced`, `WaitForConversationFullyIdle`, `SignalExecutableIdle`, `ResumeConversationsFromRestart`, `isConversationBusy`, `waitForCreationIfInFlight`, `beginCreation`

### 1.2 The turn loop
`HandleUserInteraction`, `SendUserCascadeMessage`, `StreamAgentStateUpdates`, `RequestAgentStatePageUpdate`, `maybeSendDeferredRecoveryMessage`, `sendRecoveryMessage`, `sdkCancelOnExecutableCanceling`

### 1.3 Configuration (this is the policy surface)
`GetResolvedCascadeConfig`, `getCascadeConfig`, `getCascadeConfigForTrajectory`, `ResolveRequestAgentConfig`, `getDynamicOverrideConfig`, `getUSSCascadeConfig`, `adjustCascadeConfigForBattleMode`, `conversationPreset`, `presetFor`, `presetOwner`, `forcedContribVariantForStaticConfig`, `previousContribVariant`, `narrowSkillsForRuntime`, `agentConfigModel`, `inheritLastTrajectoryModel`, `populatePlatformModels`

### 1.4 Trajectories (the audit record)
`GetTrajectory`, `GetTrajectoryForServing`, `GetReadOnlyTrajectoryForServing`, `LoadTrajectory`, `SaveTrajectory`, `DeleteTrajectory`, `ReloadTrajectoryIfLoaded`, `RevertToStep`, `GetRevertPreview`, `getSnapshotRevertPreview`, `snapshotRevertEnabled`, `getRevertMetadata`, `getSnapshotRevertPreview`, `storedTrajectory`, `trajectoryExists`, `getTrajectoryMetadata`, `Trajectories`, `ResidentTrajectoryCount`, `ConversationSummary`, `ListConversationSummaries`, `UpdateSummaryForID`, `UpdateSummaryForTrajectory`, `conversationSummary`, `updateSummary`, `ChapterTitles`, `generateChapterTitle`, `cancelChapterTitles`, `truncateChapterTitles`

### 1.5 Forking / workspaces
`ForkConversation`, `checkForkPreconditions`, `checkForkTarget`, `cloneForkWorkspace`, `provisionForkWorkspace`, `forkArtifactDirectory`, `forkSnapshotVersion`, `forkNameFor`, `appendForkNotice`, `recordForkFinalized`, `streamForkArtifacts`, `inheritCurrentWorkspaceForkOptions`, `copyForkPermissionPreset`, `shouldPopulateForkProvenance`, `cloneSourceTrajectoryForReference`, `cloneSourceWorkspacesForReference`, `RestoreWorkspaces`, `CleanUpWorkspaces`, `CleanUpWorktreesInArtifacts`, `CleanupMappedWorkspaces`, `cleanupPreservationClone`, `restoreOriginalStateFromReference`, `backUpOriginalState`, `revertOriginalConversationToFork`, `mergeWorkspacesWithStrategy`, `workspaceBaseName`, `artifactDirHasGit`, `copyArtifacts`, `copyConversationTitle`, `wsResolver`, `ResolveWorkspaceURIs`

### 1.6 Battle Mode (best-of-N)
`StartBattleMode`, `EndBattleMode`, `ValidateBattleMode`, `EnsureBattleModePreconditions`, `prepareBattleModeForks`, `prepareBattleModeWorkspaces`, `partitionBattleModeWorkspaces`, `mergeBattleModeWorkspaces`, `mergeBattleModeConversation`, `applyBattleModeWinner`, `promoteBattleModeWorktree`, `remountBattleModeOverlays`, `discardWinnerWorkspaces`, `cleanupBattleMode`, `finalizeBattleModeMetadata`, `EliminateBattleModeArm`, `BattleModePinnedModel`, `adjustCascadeConfigForBattleMode`, `forkConversationForBattleMode`, `forkTrajectoryForBattleMode`

### 1.7 Side-questions (nested sub-conversations)
`applySideQuestionConfig`, `checkSideQuestionOwnership`, `ensureSideQuestionPromotionIdle`, `ownedSideQuestionCascadeIDs`, `sideQuestionCascadeIDs`, `registerSideQuestionOnParent`, `unregisterSideQuestionFromParents`, `seedSideQuestionFallbackTitle`, `writeGeneratedSideQuestionTitle`, `inheritSideQuestionOptions`, `resolveConversationTitleModel`, `maybeGenerateConversationTitle`

### 1.8 Sub-agents (ownership)
`allowForkWithSubagents`, `backfillSubagentsIfEmpty`, `ensureNoRunningTasksOrSubagents`, `isSubagentKilled`, `ownsDirectSubagent`, `resolveSubagentParent`, `unreplaceSyntheticSubagents`, `RunningTasks`

### 1.9 Data governance
`PersistSensitivityLevel`, `UpdateLoadedSensitivityLevel`, `resolveSensitivityLevel`, `resolveInMemorySensitivityLevel`, `loadedSensitivityLevel`, `inheritsSensitivityFrom`, `persistInheritedSensitivityLevel`
`newDefaultPermissionManager`, `conversationScopedPermissionsEnabled`, `conversationTreeGrants`, `copyForkPermissionPreset`
`shouldEnableCostAccounting`, `shouldDisableRehydration`, `shouldEnableRehydration`

---

## 2. How a Cascade turn actually runs

```mermaid
flowchart TD
  A["User input"] --> B["HandleUserInteraction /<br/>SendUserCascadeMessage"]
  B --> C["newAgentConversation →<br/>createExecutor / loadExecutor"]
  C --> D["ResolveRequestAgentConfig<br/>getDynamicOverrideConfig<br/>GetResolvedCascadeConfig"]
  D --> E{"admin_controls<br/>OverrideCascadeConfig?"}
  E -- "yes" --> F["admin overrides applied"]
  E -- "no" --> G
  F --> G["executeOne / processAgentExecution"]
  G --> H["Cortex step loop<br/>(tools, hooks, policyguardian)"]
  H --> I{"action vetted?"}
  I -- "deny" --> J["blocked, logged"]
  I -- "allow" --> K["model_api call<br/>→ Gemini / Vertex / Anthropic / OpenAI-compat"]
  K --> L["trajectory step recorded<br/>SaveTrajectory"]
  L --> M{"turn done?"}
  M -- "no" --> H
  M -- "yes" --> N["StreamAgentStateUpdates<br/>ConversationSummary"]
  J --> M
```

Key facts that fall out of the symbols:

1. **Config is resolved per-trajectory, then can be overridden.** `getCascadeConfig` → `getCascadeConfigForTrajectory` → `getDynamicOverrideConfig` → `getUSSCascadeConfig` (Unified State Sync) → `adjustCascadeConfigForBattleMode`. **And `admin_controls.(*Manager).OverrideCascadeConfig` sits on top of all of it.** That is the enterprise kill-switch.
2. **Every turn writes a trajectory.** `SaveTrajectory` / `LoadTrajectory` / `RevertToStep` / `GetRevertPreview`. This is the audit trail and the revert mechanism.
3. **Sensitivity level is a first-class, inherited field** — `PersistSensitivityLevel`, `inheritsSensitivityFrom`, `persistInheritedSensitivityLevel`. Forks inherit it (`copyForkPermissionPreset`). This is the data-classification lever.
4. **Revert is real** — `RevertToStep`, `getSnapshotRevertPreview`, `snapshotRevertEnabled`, `restoreOriginalStateFromReference`, `backUpOriginalState`. Destructive actions are checkpointed.
5. **Cost accounting is on a switch** — `shouldEnableCostAccounting`, `agent_state_component.CostAggregator.SetSubagentCost`.
6. **A Cascade can be killed and optionally revived** — `KillAgent` / `MaybeReviveAgent` / `ForceStopTree`. Kill is a tree operation (`ForceStopTree`), not a single process.

---

## 3. Egress path — where the network call physically happens

Cascade → Cortex → `jetski/model_api/backends/`:

| Backend | Target |
|---|---|
| `backends/geminiapi/geminiapi` | Gemini API |
| `backends/geminiapi/vertex` | Vertex AI |
| `backends/geminiapi/web` | web path |
| `backends/geminiapi/client` | transport |
| `backends/components/continuation` | stream continuation / mid-stream retry / max-tokens legs (`Orchestrator.EvaluateDialError`, `canResumeOnError`, `isResourceExhaustedError`, `commitCheckpointTokens`) |
| `backends/components/genairequest` / `genairesponse` | request/response marshalling |
| `backends/components/websearch` | web search |
| `cloud/developer_experience/cloudcode/pkg/modelproxy` | Cloud Code model proxy |
| `.../converters/anthropic/anthropicconverter` | Anthropic Messages wire codec |
| `openai_go/v3` (vendored) | OpenAI-compatible |

Plus non-model egress owned by Cascade's executor: terminal commands (via `sandboxproxy`), browser control (`ext/plugins/browser`), file reads, `PlatformClient.{GetWebSearchResults,RewriteURL,CheckURLAntivirus}`.

**Also note** the stream-continuation layer will transparently **retry and resume** long generations (`MidStreamRetryCount`, `MaxMidStreamRetries`, `SleepForMidStreamRetry`, `Eval...DialError`, `hasRemainingOutputTokenBudget`). From a netflow standpoint a single logical turn can be many TCP/TLS sessions.

---

## 4. What IT should put in the report

**Recommend to allow / observe (required for function):**
- Egress to the LLM gateway (`AGY_LLM_GATEWAY_CLIENT_CERT` mTLS) and, depending on catalog, Anthropic and OpenAI-compatible endpoints.
- Local loopback `127.0.0.1:5387` (LanguageServerService) — this is the local control plane, not egress.
- `https://play.googleapis.com/log` (Clearcut telemetry).

**Recommend to control (the levers that exist):**
| Lever | Mechanism |
|---|---|
| Pin/replace the model catalog | `/etc/antigravity/admin_settings.json` → `AdminFileSetsModels`, `TieredModelConfig.ApplyToProto` |
| Disable multi-agent entirely | `admincontrols.disableNativeSwarm`, `config.nativeSwarmEnabled`, `prodvariants.ProdNoSubagents` |
| Force gateway-only (no direct Anthropic/OpenAI) | `GatewayConfig.IsEnabled`, `IsRouteWebFetch`, `LoadGatewayClientCertificate`, `NormalizeGatewayBaseURL` |
| Lock permissions | `IsPermissionPresetLocked`, `EffectivePermissionPreset`, `ApplyPermissionModel` |
| Kill browser / marketplace / plugins / MCP | `IsBrowserDisabled`, `IsMarketplaceDisabled`, `IsPluginsDisabled`, `IsMcpEnabled`, `GetMcpAllowlist` |
| Constrain URLs | `IsURLAdminBlocked`, `ValidateBrowserActuationURL`, `enforceActuationAllowedUrlsGrants` |
| Constrain sandbox / terminal / file policy | `overrideSandboxModeEnabled`, `overrideTerminalCommandAutoExecutionPolicy`, `overrideOutsideWorkspaceFileAccessPolicy` |
| Override the whole Cascade config | `OverrideCascadeConfig` |
| Data classification | `PersistSensitivityLevel` / `inheritsSensitivityFrom` |
| Telemetry volume | `If true, disable telemetry logging`, `DISABLE_LOGGING`, `CLIENT_TRAJECTORY_VERBOSITY`, `CONVERSATION_TRACKING_DISABLED` |

**Recommend to inventory / DLP-match (the recording surface):**
`RecordFullTrajectoryAnalytics`, `RecordTrajectorySegmentEvents`, `RecordCortexTrajectory(Step|Batch)`, `RecordCortexCodingPlan/Step/StepFeedback`, `RecordCortexGeneratorMetadata`, `RecordCortexExecutionMetadata`, `RecordCommitMessageGeneration`, `RecordCommandUsage`, `RecordGitTelemetry`, `RecordCascadeUsage`, `RecordAnalyticsEvent`, `RecordAsyncTelemetry`, `RecordContextToPrompt`, `RecordStateInitializationData`, `BatchRecordPrompts`, `BatchRecordChatRequestRecords`, `UploadPerformanceProfile`, `RecordClientEvent`, `RecordTrajectoryAnalytics`, `SendTelemetry`, `JetskiRemoteAgentProxyService.*` (117 methods — the remote management plane).

**Recommend to flag as high-value audit targets:**
- `RevertToStep` / `GetRevertPreview` / `snapshotRevertEnabled` — evidence of checkpointed destructive action.
- `ForkConversation` / Battle Mode forks — N× workspace copies and N× inference spend.
- `PersistSensitivityLevel` — where data classification is set or inherited.

---

## 5. Jetbox — the short answer (for completeness)

Jetbox is **local persistence only**. Package `language_server/jetbox_state_store/`, protos `jetbox_state_pb` + `jetbox_summaries_pb`.

It holds:
- `AppStateStore.{Read,Edit,OnDidChange}` — UI/app state
- `UserConfigStore.{Read,Edit,OnDidChange}` — the user's `config.json`
- `Store.{GetState,WriteState,ReadAppState,ReadUserConfig,RemoveUserConfigEntry,Subscribe}`
- **Permission grants**: `MigratePermissionGrants`, `EnableGrantsV2Migration`, `GrantsV2MigrationEnabled`, `SandboxEnabledForGrantsMigration`, `SeedAutoPermissionPreset` — it is the local store for what the user has approved
- `SetDefaultMagicWorkspaceVcs`, `InitialUserConfigMissing`, `ConsumeInitialUserConfigMissing`
- A **subscribe** surface so backends get change notifications: `JetboxSubscribeToSummaries`, `JetboxSubscribeToState`, `JetboxSubscribeToGcertState` (gcert = Google corporate auth token state)

**Verdict for IT:** not a separate capability worth deep analysis. It matters in exactly two ways: (1) it is where **permission grants and auth-token state live on disk** — relevant to data-at-rest and to any policy that says "reset user approvals"; (2) it is local-only (`failed to create Jetbox state store` is a startup failure, not a network one). Note its path in a data-at-rest inventory and move on.

---

## 6. Residual unknowns (be honest about these upward)

1. **CascadeConfig's full field set.** We have the accessors and the override hooks, not the message schema dump. `evidence/proto_files.json` has partial `cortex_go_proto` messages; a `.proto` source drop or a gRPC reflection capture would close this.
2. **Default posture** of `AdminFileSetsModels` / `IsGatewayEnabled` on a consumer build.
3. **Whether BYOK / OpenRouter / Databricks paths are reachable** on a managed enterprise account, or only gated behind `resolveAuthMode` / `GetUserTier` / `IsBusinessEnterprise`.
4. **`getUSSCascadeConfig`** (Unified State Sync) — implies config can come from a synced remote source. Needs confirmation of whether that is cloud-pushed.

---

## 7. One-paragraph summary for the IT writeup

> Antigravity's `language_server` is a Go monolith internally called **Jetski**. The unit that does work is **Cascade** — a conversation/execution manager that resolves a `CascadeConfig` (overridable by `/etc/antigravity/admin_settings.json`), runs a Cortex step loop, records a revertible **trajectory** per turn, and calls out to model backends that are **multi-provider** (Google Gemini/Vertex, Anthropic, and OpenAI-compatible including BYOK/OpenRouter/Databricks). Cascade also owns forking, side-questions, Battle Mode (best-of-N), sub-agent ownership, sensitivity-level inheritance, and cost accounting. Multi-agent is a native "swarm" board with per-member read cursors, quota-aware model binding, and terminal kill semantics; it can be disabled by admin control. Telemetry is substantial (full trajectory analytics, prompts, command and git usage, performance profiles, Clearcut logs) and is redacted but client-verbosity-adjustable. **Recommendation:** pin the model catalog and force gateway-only egress via admin settings, lock permission presets, decide on the multi-agent feature explicitly, and DLP-match the `Record*` RPC surface plus `JetskiRemoteAgentProxyService` (the remote management plane).
