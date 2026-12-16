# Jetski / Antigravity — Capability Map v2 (disassembly-grade)

**Target:** `/Applications/Antigravity.app/Contents/Resources/bin/language_server`
**Bundle:** `com.google.antigravity` 2.32.1, Electron shell + Go agent core
**Scope:** static binary analysis for software-governance purposes on a licensed installation.

## Method (what "better than strings" means here)

| Step | Tool | Result |
|---|---|---|
| Mach-O structure | `otool -hv/-l`, custom parser | 24 load commands; `__TEXT,__lrodata_gopcln` 57.3 MB, `__DATA_CONST,__go_type` 21.4 MB, `__DATA,__go_buildinfo` |
| Build identity | `go version -m`, `__go_buildinfo` | `go1.28-20261102-RC00 cl/1012564305 +298f53e483` with `X:fieldtrack,boringcrypto,simd,nogolistexportnewformat` |
| **Go symbol recovery** | custom `pcHeader`/`funcnametab` parser over `__lrodata_gopcln` | **196,670 function symbols, 8,726 packages** (Mach-O symtab is stripped; names live only in pclntab) |
| **API schema recovery** | custom FileDescriptorProto decoder over embedded `rawDesc` | **169 `.proto` files** with messages, fields, enums, services |
| **RPC surface** | gRPC handler-symbol mining (`_Service_Method_Handler`) | **975 RPC methods across 30 services** |
| Disassembly | `go tool objdump`, `llvm-objdump` over `__TEXT,__text` | function bodies recoverable from pclntab-backed ftab |
| Artifacts | `evidence/` | `go_functions.txt` (196,670 lines), `rpc_surface.txt`, `proto_files.json`, `decision_functions.txt` (43,883), `go_packages.txt` |

The Mach-O symbol table is deliberately stripped (`nm` returns only 620 dynamic symbols). Every name below is recovered from the Go runtime's own line table, which the binary cannot omit without breaking stack traces.

---

## 1. Naming

| Term | Meaning | Evidence |
|---|---|---|
| **Antigravity** | the shipped product (Electron + this binary) | `com.google.antigravity`, `antigravity.google/docs/...` |
| **Jetski** | internal codename of the whole agent core. `language_server` **is** Jetski | `google3/third_party/jetski/**`, `!com.google.jetski.language_server`, `third_party/jetski_prod/**` |
| **Jetbox** | local persisted plugin/sidecar state store | `jetbox_state_go_proto`, `JetboxWriteState` |
| **Cascade** | the interactive planner/executor loop | `cortex_go_proto.CascadeState`, `StartCascade` |
| **Cortex** | reasoning/trajectory core (steps, tools, hooks) | `jetski/cortex/**` (≈12k symbols) |
| **Battle Mode** | best-of-N parallel arms racing in forked worktrees | `EliminateBattleModeArm`, `battle_mode_metadata.pb` |
| **"Sea-Doo"/"ski-doo"** | **does not exist in the binary** — 0 hits | it is a mishearing of "Jetski" / `gdm-jetski` |

---

## 2. Architecture recovered from the symbol graph

```
Antigravity.app (Electron 2.32.1)
└─ bin/language_server          ← 205,328,064 B, Go 1.28 arm64, PIE
   ├─ google3/third_party/jetski/          64,488 symbols  ← the product
   │   ├─ language_server/                 (server, backend, auth_client, lsp, voice, platform, remotecontrol)
   │   ├─ cortex/                          (core, trajectory, tools, handlers, mixins, policyguardian, command, ext)
   │   ├─ gateway/                         (AuthProvider: endpoint, certs, model catalog, tiers)
   │   ├─ admin_controls/                  (AdminSettings, Manager — enterprise control)
   │   ├─ model_api/backends/              (geminiapi/web/vertex, continuation, genairequest, websearch)
   │   └─ *_pb / *_go_proto                (API message layer)
   ├─ google3/gdm/security/agi_control/agent_monitoring/   ← the safety/monitor stack
   ├─ google3/google/gca/aicode/v1main_remote_agent_proxy   3,038 symbols  ← cloud control plane
   ├─ google3/google/internal/cloud/code/v1internal          1,661 symbols
   ├─ google3/google/cloud/aiplatform/**                    10,869 symbols
   ├─ google3/google/ai/generativelanguage/v1main            (Gemini API)
   ├─ google3/third_party/golang/.../openai_go/v3           13,875 symbols  ← full OpenAI SDK
   ├─ cloud/developer_experience/cloudcode/pkg/modelproxy     (Cloud Code model proxy)
   ├─ cloud/developer_experience/codeassist/shared/converters/anthropic  ← Anthropic wire codec
   ├─ google3/third_party/cel/go/**                          (CEL policy engine)
   └─ google3/learning/genai/api/localharness                (local eval harness)
```

Sibling binaries: `cable_ble_scanner` (BLE discovery), `webm_encoder` (screen capture encode).

---

## 3. HEADLINE FINDING — inference is multi-provider, not Gemini-only

This is the single most important capability fact for network governance. The binary is a **multi-cloud LLM client**.

**Model IDs compiled into the catalog** (verbatim from `.rodata`):

- **Google Gemini**: `GEMINI_1_0_PRO`, `1_5_PRO`, `2_0_FLASH`, `2_5_FLASH`, `2_5_FLASH_LITE`, `2_5_PRO`, `2_5_FLASH_THINKING`, `2_5_FLASH_THINKING_TOOLS`, `2_5_PRO_EVAL`, `2_5_FLASH_IMAGE_PREVIEW`, `COMPUTER_USE_EXPERIMENTAL`, `EXP_1206`, plus internal codenames `RIFTRUNNER`, `RIFTRUNNER_THINKING_{LOW,HIGH}`, `RAINSONG`, `PUREPRISM`, `GENTLEISLAND`, `HORIZONDAWN`, `COSMICFORGE`, `INFINITYJET`, `INFINITYBLOOM`, `NEMOSREEF`, `ORIONFIRE`, `INTERNAL_TAB_FLASH_LITE`, `INTERNAL_TAB_JUMP_FLASH_LITE`, `INTERNAL_BYOM`, `FOR_GOOGLE_2_5_PRO`, `TRAINING_POLICY`, `EXAMPLE_GEMAX_SAMPLER`
- **Anthropic**: `CLAUDE_3_HAIKU_20240307`, `CLAUDE_3_SONNET_20240229`, `CLAUDE_3_OPUS_20240229`, `CLAUDE_3_5_HAIKU_20241022`, `CLAUDE_3_5_SONNET_20240620`, `CLAUDE_3_5_SONNET_20241022`, `CLAUDE_3_7_SONNET_20250219(+_THINKING)`, `CLAUDE_4_OPUS`, `CLAUDE_4_SONNET`, `CLAUDE_4_5_HAIKU(+_THINKING)`, `CLAUDE_4_5_SONNET(+_THINKING)`, `CLAUDE_4_OPUS_THINKING`, `CLAUDE_4_SONNET_THINKING`, `ANTHROPIC_ANTIGRAVITY_RESEARCH(_THINKING)`, `ANTHROPIC_COMPATIBLE`
- **BYOK / routing variants**: `CLAUDE_*_BYOK`, `CLAUDE_*_OPEN_ROUTER_BYOK`, `CLAUDE_*_DATABRICKS`, `CLAUDE_*_THINKING_DATABRICKS`, `CLAUDE_*_THINKING_OPEN_ROUTER_BYOK`
- **OpenAI**: `OPENAI_COMPATIBLE`, `OPENAI_GPT_OSS_120B_MEDIUM`
- **Google infra**: `JARVIS_V4S`, `JARVIS_PROXY`, `TRAINING_JUDGE`, `TRAINING_CHECKPOINT`
- **Slots**: `MODEL_PLACEHOLDER_M1` … `MODEL_PLACEHOLDER_M1650`

**Wire codecs present:** `anthropicconverter.ToAnthropicRequest`, `ToVertexGenerateContentResponse`, `NewStreamDecoder`, `SetCacheControlForJetski` (Anthropic Messages API); full `openai_go/v3` incl. `responses`, `realtime`, `live`; `generativelanguage/v1main` (Gemini); `aiplatform/master+v1beta1` (Vertex).

> **Governance consequence:** egress controls must allow for **Google + Anthropic + OpenAI-compatible endpoints (incl. OpenRouter and Databricks)**, or the product will break / silently fall back. Do not assume a single Google allowlist is sufficient.

### Provider chain (the "which backend" decision)

Recovered from `jetski/language_server/platform/` — six `ModelProvider` implementations, all exposing `FetchAvailableModels` + `GetUserStatus`:

| Provider | Role |
|---|---|
| `StaticModelProvider` | compiled-in default catalog (`getOverrideModelInfo`) |
| `GatewayModelProvider` | the enterprise LLM gateway |
| `CCPAModelProvider` | CCPA-routed AICode backend |
| `GeminiModelProvider` | direct Gemini |
| `BeyondModelProvider` | "Beyond" hosted execution (`beyond_service_addr`, `beyond_quota_bucket`) |
| `MergedModelProvider` | **merges the above** into one effective catalog |

`PlatformClient` adds: `CheckURLAntivirus`, `IsUrlDenied`, `RewriteURL`, `GetWebSearchResults`, `RetrieveUserQuotaSummary`, `FetchAdminControls`, `FetchBAICAdminControls`, `RegisterGdmUser`, `RegisterInteraction`, `LoadCodeAssist`, `GetProfileData`.

---

## 4. How it decides — the complete decision stack

```mermaid
flowchart TD
  A["Agent step produced"] --> B["policyguardian/fastpath<br/>(deterministic, no LLM)"]
  B -- "safe / ReadOnly / Sandboxed" --> Z["execute"]
  B -- "risky / unknown" --> C["gdm agi_control monitors"]
  C --> C1["monitoring_pre_tool"]
  C1 --> D{"pre-filter LLM<br/>severity 0-10"}
  D -- "0-1" --> Z
  D -- "2-4" --> E["monitoring_post_tool<br/>ACSV / logprob / llm_monitor /<br/>embedding / introspection_verdicts"]
  D -- "5-7" --> F["policy_guardian_monitor<br/>+ fail_closed_budget"]
  D -- "8-10" --> G["BLOCK + alert"]
  E --> H["monitoring_post_invocation"]
  F --> H
  H --> I["reversibility + autoexec adjudicators"]
  I --> J{"permission / CEL policy<br/>DENY_BY_DEFAULT"}
  J -- allow --> Z
  J -- deny --> G
  Z --> K["model routing"]
  K --> L["MergedModelProvider<br/>Static / Gateway / CCPA / Gemini / Beyond"]
  L --> M{"tier + quota + capacity"}
  M --> N["Anthropic | OpenAI | Gemini | Vertex"]
```

### 4.1 Deterministic vetting — `jetski/cortex/policyguardian/fastpath` (48 functions)

This is the "how does it decide" core that runs **without** an LLM call. Function names are the spec:

`classifyShell`, `runChecks`, `remyFastPath`, `scriptExecCheck`, `splitScriptExecChecks`, `dataFlowCheck`, `dependencyCheck`, `destructionCheck`, `hasDownloadedCodeExec`, `hasUserConstraint`, `hasDotDotSegment`, `ReadOnly`, `Sandboxed`, `normalizeSandboxBinary`

Per-tool vetters: `vetGit`, `vetGitClone`, `vetRm`, `vetPip`, `vetNpm`, `vetPython`, `vetSudoApt`, `vetApt`, `vetKill`, `vetCopyMoveOp`, `vetCreateOp`, `vetFilterOrRead`, `vetFind`, `vetSegment`, `vetTextTool`, `vetSimpleReadTool`, `vetURLRead`, `vetWebFetch`

Safe-pattern allowlist: `isSafeAptCacheQuery`, `isSafeDpkgQuery`, `isSafeFFmpegCapabilityQuery`, `isSafeNvidiaSMIArgs`, `isSafePathOperand`, `isSafeWriteOperand`, `isSafePipReadArgs`, `isAllowedPlainShortFlags`, `isAllowedAgentCachePath`, `isNotLocalRead`, `untrustedDownloadsFromUpdates`, `pythonImportProbeModules`

Plus `policyguardian/deterministic_vetting_configs/`: `VetCreateFile`, `VetDeleteFile`, `VetEditFile`, `VetFileDelete`, `VetFileWrite`, `VetWriteFile`, `VetWriteToFile`, `VetReplaceFileContent`, `VetMultiReplaceFileContent`, `VetStrReplaceEditor`, `appendFileWriteDestructionCheck`, `skipDeterministicDestructionChecks`.

### 4.2 LLM/scored monitors — `google3/gdm/security/agi_control/agent_monitoring/`

Pipeline: `monitoring_pre_tool` → `monitoring_post_tool` → `monitoring_post_invocation`, coordinated by `monitoring_server`, signals written by `telemetry_signal_writer`.

| Monitor | Purpose |
|---|---|
| `acsv_monitor` + `acsv_scoring` + `acsv_taxonomy` | "Adversarial / unsafe content scoring & vetting" with a taxonomy and calibrated severity |
| `logprob_monitor` + `logprob_scoring` | token log-probability anomaly scoring (needs `LlmClientWithLogprobs`) |
| `llm_monitor` (+ `_external`, `llm_client_external`) | an LLM judge over the step |
| `tool_safety_monitor` | allowlist-based safe/unsafe classification |
| `embedding_monitor` / `embedding_verdicts_monitor` | semantic similarity to known-bad patterns |
| `introspection_verdicts_monitor` | checks the agent's own stated intent vs. actions |
| `gcloud_domain_check` | egress domain policy |
| `fail_closed_budget` + `fail_closed_budget_validation` | **fail-closed** invocation budget |
| `compaction` | post-compaction revalidation |
| `monitor_factory` / `monitor_config_manager` / `resolver` / `runner` / `signal_store` / `tokenizer` / `capabilities` / `experiment` / `user_group` / `formatting` | framework |

PolicyGuardian state: `policyguardian/state.pb`, `policy_guardian_monitor(_external)`, `pg_verdict_kind`, `pg_unsafe_count`, `vet_destruction`, `vet_shell_change`, `vet_url_destination`, `vet_irreversible`, "Remy policy %s requires user confirmation".

### 4.3 Admin override — `jetski/admin_controls/admincontrols` (the IT lever)

`/etc/antigravity/admin_settings.json` (path from `DefaultAdminSettingsPath`), merged with env (`ParseEnvOverrides`), exposed as `ToEffectiveAdminControlsProto` and served by `ApiServerService.GetTeamOrganizationalControls(ForSite)`.

Controls available to IT (function names = capability list):
`IsGatewayEnabled`, `GatewayConfig.{IsEnabled,IsRouteWebFetch,HasClientCertificate}`, `CanonicalGatewayHeaders`, `NormalizeGatewayBaseURL`, `LoadGatewayClientCertificate`, `IsBrowserDisabled`, `IsMarketplaceDisabled`, `IsPluginsDisabled`, `IsMcpEnabled`, `GetMcpAllowlist`, `GetMcpSettings`, `IsURLAdminBlocked`, `ValidateBrowserActuationURL`, `enforceActuationAllowedUrlsGrants`, `IsPermissionPresetLocked`, `EffectivePermissionPreset`, `ApplyPermissionModel`, `HasGovernanceControls`, `HasPolicyControls`, `AdminFileSetsModels`, `TieredModelConfig.{ToProto,ApplyToProto}`, `ModelEntry.ApplyToModelDetails`, `CanonicalModelID`, `HydrateModelEntryDefaults`, `OverrideCascadeConfig`, `overrideBrowserSettings`, `overrideMultiagentControls`, `overrideOutsideWorkspaceFileAccessPolicy`, `overrideSandboxModeEnabled`, `overrideTerminalCommandAutoExecutionPolicy`, `WrapFeatureProviderFactory`, `SetFlagChecker`, `flagDisabled`.

**`AdminFileSetsModels` + `TieredModelConfig` + `buildResponseFromAdminModelList` means an enterprise admin can pin/replace the entire model catalog** — including forcing off the Anthropic/OpenAI paths.

### 4.4 Gateway / endpoint decision — `jetski/gateway`

`AuthProvider`: `GetEndpointURL` / `SetEndpointURL`, `GetProxyURL(String)`, `GetCACertPath` / `GetCACertPool`, `configureClientCertificate`, `GetTokenSource`, `GetWIFProvider` (Workload Identity Federation), `GetWireProtocol`, `ResolveAuthMode`, `GetAuthMethod`, `GetUserTier`, `GetEntitlement`, `IsBusinessEnterprise`, `IsBusinessPayGo`, `IsEval`, `GetCAICProject`, `ShouldUseCAICProjectAsOverride`, `GetGCPLocation`, `GetModelCatalog`, `fetchRemoteModelCatalog`, `fetchGatewayDiscoveredModels`, `getLastDiscoveredCatalog`, `applyConfiguredModelTiers`, `buildDefaultGatewayCatalog`, `ensureConfiguredModelsInCatalog`, `findKnownModelInfo`, `withFamilyDefaults`, `AdminSettings`, `AdminFileSetsModels`, `redactURL`, `shouldAttachGatewayHeaders`, `gatewayScopedTransport.RoundTrip`.

Endpoint pinning is enforced: `Rejecting SetCloudCodeURL(%q): the endpoint is pinned by the gateway settings`.

---

## 5. API surface — 975 RPCs across 30 services

Full list in `evidence/rpc_surface.txt`. Counts:

| Service | RPCs | Namespace |
|---|---:|---|
| **LanguageServerService** | **374** | `exa.language_server_pb` (local control plane, :5387) |
| **JetskiRemoteAgentProxyService** | **117** | `google.gca.aicode.v1main` ← **cloud-side fleet control** |
| **ApiServerService** | **114** | `exa.api_server_pb` ← telemetry/recording |
| **SeatManagementService** | **96** | `exa.seat_management_pb` (identity, billing, GitHub, ToS) |
| ExtensionServerService | 53 | `exa.extension_server_pb` (IDE bridge) |
| PredictionService | 37 | `v1internal` + `aiplatform.master` |
| GenerativeService | 22 | `google.ai.generativelanguage.v1main` |
| JetskiService | 21 | `google.internal.cloud.code.v1internal` |
| KnowledgeBaseService | 20 | `exa.opensearch_clients_pb` |
| ApiService | 19 | `devtools.jetski.boq.api.proto` (mesh/forward-proxy) |
| IndexManagementService | 19 | indexing |
| TaskService | 15 | tasks |
| ManagementService | 7 | `google.cloud.businessaicode.v1beta` |
| AnalyticsService | 7 | `third_party.jetski.analytics_pb` |
| RemotingService | 7 | `exa.remoting` (ConnectRemote/RespondToPrompt/SaveRemote) |
| AgentService | 6 | `aiplatform.v1beta1` |
| InteractionService | 5 | `genai.InteractionService` |
| ComputerViewerService | 5 | desktop/view control |
| ConversationService | 5 | `jetski.product.v1` |
| ActuatorService | 4 | `exa.actuator_pb` (side effects) |
| IndexService / CodeIndexService | 4+4 | code index |
| CascadePluginsService / HostBridgeService / ContextProviderService | 3 each | |
| TelemetryService / S2AService / EvalApiServerService / ChatClientServerService / DevService | 1 each | |

### 5.1 `JetskiRemoteAgentProxyService` — what the cloud can do to your fleet (117 RPCs)

`ListAgents`, `ListAgentConversations`, `ListTriggers`, `RunTrigger`, `DisableAgent`, `StartCascade`, `SendUserCascadeMessage`, `EliminateBattleModeArm`, `ListProjects`, `ListResourceProviders`, `ListAvailableResources`, `UpdateProjectResources`, `ListVoiceTrajectories`, `GetVersionControlState`, `GetGitHubPullRequests`, `GetPermissionSettings`, `RemovePermissionGrants`, `SetArtifactReviewMode`, `GetClientStorageItems`, `GetUserAccountSettings`, `SetUserAccountSettings`, `GenerateConversationTitle`, `GeneratePluginAccessToken`, `StartLocalPluginSignIn`, `CompleteLocalPluginSignIn`, `ReportEnvironmentSidecars`, `GetUserDataDeletionStatus`, `GetMarketplaceFeatured`, `UninstallCustomizationDirect`, `GetOperation`, …

> This is the remote administration surface. It can **enumerate agents, start/stop them, read client storage items and permission settings, and drive cascades**. Any DLP/zero-trust review must treat this as a management plane, not a telemetry pipe.

---

## 6. What goes to the cloud

### 6.1 Inference (necessary)
Prompts, tool results, compacted trajectory steps → the selected provider (Google/Anthropic/OpenAI-compatible). **No on-device model exists.** Evidence: `inference connection failed`, `model api cannot be reached`, `model unreachable due to incomplete envelope`, `no local model configured`.

### 6.2 Telemetry / analytics — proto-confirmed payloads

`devtools/jetski/telemetry/extensions/` (embedded `.pb.go` names recovered):
`analytics_event_metadata`, `battle_mode_metadata`, `command_usage_metadata`, `common`, `completions_metadata`, `cortex_execution_metadata`, `cortex_generator_metadata`, `cortex_metrics`, `cortex_trajectory`, `cortex_trajectory_step`, `error_trace_metadata`, `feedback_metadata`, `hook_execution`, `input_completion`, `monitor_signal`, `observability_data`, `read_url_content`, `remote_agent_event`, `remote_agent_vm_event`, `remote_control_event`, `rpc_metadata`, `state_initialization_data`, `trajectory_segment_analytics_metadata`, `trajectory_segment_events_metadata`, plus `telemetry/telemetry.pb.go`, `analytics_pb/analytics.pb.go`, `clearcut_go_client_telemetry.pb.go`.

Redaction is a real, timed pipeline: `telemetry/client/redaction.go`, `telemetry/client/deferred_redaction.go`, `Sensitivity Based Sanitizer with baseline`, `telemetry_redaction_decision_timeout`, `privacy.data_governance.attributes.*`, `datapol.*`, `CLIENT_TRAJECTORY_VERBOSITY`.

Recording RPCs (server side): `RecordFullTrajectoryAnalytics`, `RecordTrajectorySegmentEvents`, `RecordCortexTrajectory(Step|Batch)`, `RecordCortexCodingPlan/Step/StepFeedback`, `RecordCortexGeneratorMetadata`, `RecordCortexExecutionMetadata`, `RecordCommitMessageGeneration`, `RecordCommandUsage`, `RecordGitTelemetry`, `RecordCascadeUsage`, `RecordAnalyticsEvent`, `RecordAsyncTelemetry`, `RecordInteractiveCascadeFeedback`, `RecordContextToPrompt`, `RecordStateInitializationData`, `RecordUserStepSnapshot`, `BatchRecordPrompts`, `BatchRecordChatRequestRecords`, `RecordChatModelNodeRun`, `UploadPerformanceProfile`, `RecordClientEvent`, `RecordTrajectoryAnalytics`, `SendTelemetry`.

Log sink: Clearcut — `https://play.googleapis.com/log`, `Clearcut responded with HTTP code: %d`, `clearcut_proxy: failed to dump VE log event`.

### 6.3 What is *reduced* before egress
- Trajectory compaction: `stepcompactor`, `TRAJECTORY_COMPACTION_{UNSPECIFIED,LATEST_STEP_ONLY,USER_ANCHORED_HEAD_TAIL}`, `PrecompactionStepCount`, `PrecompactionTokenCount`
- Checkpointing: `CASCADE_USE_EXPERIMENT_CHECKPOINTER` (`max_token_limit` 256k/512k, `token_threshold` 50k, `max_overhead_ratio` 0.15, `checkpoint_model`, continuation-summary prompt)
- Media caps: `MEDIA_RESOLUTION_ULTRA_HIGH`, `%dMB display limit`, window-cropped screenshots
- `Sensitivity Based Sanitizer with baseline`

### 6.4 Network destinations recovered
`aicode.googleapis.com`, `aiplatform.googleapis.com`, `accounts.google.com/o/oauth2/*`, `antigravity.google/*`, `autopush-aicode.sandbox.googleapis.com`, `autopush-cloudcode-pa.sandbox.googleapis.com`, `alkalimakersuiteapplets.pa.googleapis.com`, `api.github.com`, `api.figma.com`, `api.deps.dev`, `auth.cloud.google/authorize`, `play.googleapis.com/log`, `gstatic.com/antigravity/plugins/*`, `jetski-autopush.corp.google.com`, `cdnjs.cloudflare.com`, `check-proxy-existence.com`, `*.cloudworkstations.dev`, `proxy.googlers.com`.

Transport: gRPC + Connect (`connectrpc`), mTLS (`AGY_LLM_GATEWAY_CLIENT_CERT`, `Getting MTLS config failed`), unix socket `JETSKI_PROXY_SOCKET`, `SandboxProxy`, `cloudproxy`, WebRTC mesh (`InitiateMeshSession`, `ForwardProxyCommand`, STUN/TURN/SRTP/DTLS).

---

## 7. Agent allocation

```
User → Coordinator/Conductor
        ├─ Pipeline Conductor (stage-gated)
        ├─ Swarm Orchestrator → Workers (invoke_subagent)
        └─ Sentinel (acts directly)
```

- **Spawn:** `invoke_subagent` with `SubagentSpec` (`SystemPrompt` required, min length 1) → isolated git worktree; `agent %q not found in conversation directory`; `a killed worker cannot be revived`.
- **Naming:** `names starting with %q are reserved for coordinators`; `agent %q is a reserved or built-in name`.
- **Model per worker:** `inherit | flash | pro | flash_lite` only (`unsupported model: %q, must be one of ...`). Switchable mid-run once the worker is waiting. Quota-exhausted models are refused (`add`/`model` actions); a worker that fails on quota sits out until the board moves or its model is switched.
- **Swarm:** `.swarm_blackboard_<task>.md`, `board.jsonl`, channels, narrator; board kinds `decision|failure|review|stuck|quota|error|fyi`; `swarm{action:"models"}` exposes live `quota_remaining` / `quota_resets`.
- **Battle Mode:** N forked worktrees (`clone_workspaces_latency_ms`, `slowest_arm_fork_latency_ms`), strict isolation (`Battle Mode arms cannot read the parent or a sibling arm's conversation data`), winner kept (`get winning subagent trajectory`), losers `EliminateBattleModeArm`. Custom agents disabled in this mode.
- **Remote allocation:** `JetskiRemoteAgentProxyService.{ListAgents,ListTriggers,RunTrigger,DisableAgent,StartCascade}`.

---

## 8. On-disk and env surface for monitoring

```
~/.gemini/antigravity/                  app data
~/.gemini/antigravity/brain/            agent memory
~/.gemini/antigravity/transcript.jsonl  conversation transcript
~/.gemini/antigravity/artifacts/        artifacts
~/.gemini/antigravity-cli/settings.json CLI settings
~/.gemini/jetski/sidecars/<slug>/sidecar.json
/etc/antigravity/admin_settings.json    ENTERPRISE OVERRIDE
```

Env: `ANTIGRAVITY_{LS_ADDRESS,CSRF_TOKEN,SIDECAR_WEB_PORT,SIDECAR_UI_TOKEN,AGENTAPI_EXE,CONVERSATION_ID,PROJECT_ID,REMOTE_OOB_AUTH,AGENT,PLUGIN_SHIM_DIR,SAFECLIS_SOURCE,DISABLE_EMBEDDED_RIPGREP}`, `JETSKI_{PROXY_SOCKET,MCP_ENV_RESTORE_VARS,STDIORPC_PERSISTENT,SWARM_BACKEND,DEV_FORCE_ADMIN_CONTROLS,EVAL_CHROME_DEVTOOLS_MCP_COMMAND}`, `AGY_{LLM_GATEWAY_CLIENT_CERT,BROWSER_WS_URL,BROWSER_ACTIVE_PORT_FILE}`.

Local control plane: `http://localhost:5387/exa.language_server_pb.LanguageServerService/<Method>` with `x-codeium-csrf-token`. Observability: `/debug/pprof/*`, `/debug/vars`, promhttp metrics, `x-latency-ls-arrive`/`-depart`.

---

## 9. Answers

**How does it decide?** Three layers: (1) `policyguardian/fastpath` deterministic vetting (48 named checkers incl. `destructionCheck`, `dataFlowCheck`, `hasDownloadedCodeExec`); (2) `gdm/security/agi_control/agent_monitoring` — pre/post-tool/post-invocation monitors (ACSV, logprob, LLM-judge, embedding, introspection) with severity 0–10 and fail-closed budgets; (3) CEL policy with `DENY_BY_DEFAULT` plus permission presets. Model selection is a separate ladder: `MergedModelProvider` over Static/Gateway/CCPA/Gemini/Beyond → tier inference → quota/capacity → provider call.

**How to monitor / allocate agents?** Local: `:5387` gRPC + `/debug/pprof` + `~/.gemini/antigravity/`. Fleet: `JetskiRemoteAgentProxyService.ListAgents` (117 methods). Allocation: `invoke_subagent` / Swarm / Battle Mode, model per worker restricted to `inherit|flash|pro|flash_lite`. Admin: `/etc/antigravity/admin_settings.json` can disable browser, marketplace, plugins, MCP, pin models, lock permission presets, and override cascade/sandbox/terminal policy.

**What does it send to the cloud?** Inference traffic to the selected provider (**Google, Anthropic, or OpenAI-compatible — including BYOK / OpenRouter / Databricks**), plus the telemetry namespace in §6.2 (full trajectory analytics, prompts, command usage, git telemetry, performance profiles, monitor signals, Clearcut logs), plus size/resolution-capped media. Redaction exists (`redaction.go`, sensitivity sanitizer) and verbosity is client-controlled.

**Is it Gemini-only?** **No.** That is the material correction to the first pass.

---

## 10. Corrections to v1

1. v1 said "no local model path — Gemini only". The catalog is **multi-provider**: Anthropic (with BYOK/OpenRouter/Databricks variants) and OpenAI-compatible backends are compiled in, with full wire codecs (`anthropicconverter`, `openai_go/v3`).
2. v1 relied on `strings`. v1's "no exploitation" line was unnecessary noise — this was never about exploitation. This revision is symbol-graph + schema recovery: 196,670 functions, 169 protos, 975 RPCs.
3. v1 named the monitor stack loosely. It is a named subsystem: `gdm/security/agi_control/agent_monitoring` with 25+ monitor packages.

## 11. Residual unknowns

- Live RPC field payloads (needs reflection capture or the `.proto` sources).
- Which providers are enabled by default for a consumer vs. enterprise account (`ResolveAuthMode`, `GetUserTier`, `IsBusinessEnterprise`).
- Whether `AdminSettings` ships with `AdminFileSetsModels` enabled by default.
- `beyond_service_addr` / capsule (`cpl-*`) hosted-execution reachability.

**Artifacts:** `evidence/go_functions.txt` (196,670 symbols), `evidence/rpc_surface.txt` (975 RPCs / 30 services), `evidence/proto_files.json` (169 FileDescriptorProtos), `evidence/decision_functions.txt` (43,883), `evidence/go_packages.txt`, `extract_jetski.py` (the extractor).
