# Antigravity / Jetski — Protobuf-Derived Data-Flow Map

**Capstone report.** Built by working backwards from the protocol buffers:
169 decoded `FileDescriptorProto` messages (433 messages, 1,405 fields), cross-referenced
against 975 RPC methods across 30 services recovered from the generated gRPC handlers.

**Method:** static analysis of `/Applications/Antigravity.app/Contents/Resources/bin/language_server`
(Go 1.28 arm64, `com.google.antigravity` 2.32.1). Symbol graph (196,670 functions),
embedded proto schema decode, full disassembly. Artifacts in `evidence/` and
`~/Jet Ski/`. No runtime instrumentation.

Everything below is **[OBS]** unless marked. Field lists are verbatim from the
decoded descriptors.

---

## 0. Completeness caveat (read first)

The proto decode recovered **169 of** the descriptor blobs in the binary. Large
descriptors were truncated by the extraction window, so a few very big services
(notably `LanguageServerService`, 374 RPCs) have their **method names** recovered
from gRPC handler symbols but **not** every message field. Where a field list is
shown it is complete for that message; where a service is listed only by RPC
count, treat its payload as "unenumerated". This report does not overstate that.

---

## 1. Destination map — every wire family and where it goes

| Proto family | Files | Service(s) | Destination | Transport |
|---|---:|---|---|---|
| `exa.language_server_pb` | 3 | `LanguageServerService` (374 RPCs) | **local**, `http://localhost:5387` | gRPC/HTTP + `x-codeium-csrf-token` |
| `exa.api_server_pb` | 1 | `ApiServerService` (114) | app backend (record/telemetry) | gRPC |
| `exa.seat_management_pb` | 1 | `SeatManagementService` (96) | identity/billing backend | gRPC |
| `exa.extension_server_pb` | 1 | `ExtensionServerService` (53) | IDE extension (local) | gRPC |
| `exa.index_pb` | 1 | `IndexManagementService` (19), `IndexService`, `CodeIndexService` | **code/vector index** | gRPC |
| `exa.opensearch_clients_pb` | 1 | `KnowledgeBaseService` (20) | **OpenSearch** knowledge base | gRPC |
| `exa.actuator_pb`, `chat_pb`, `remoting_pb`, `project_pb`, `vcs_pb`, `analytics_pb`, `plugin_context_pb`, `reactive_component_pb`, `jetbox_state_pb`, `unified_state_sync_pb`, `code_edit_pb`, `cascade_plugins_pb`, `host_bridge_pb`, `context_module_pb` | 13 | various (3–19 RPCs) | local / IDE bridge | gRPC |
| `google.internal.cloud.code.v1internal.*` | 9 | `JetskiService` (21), `PredictionService`, `CloudCode` | **Cloud Code / `cloudcode-pa`** | gRPC (CCPA legacy path) |
| `google.cloud.businessaicode.v1beta.*` | 5 | `ManagementService` (7), `TelemetryService`, `PredictionService` | **BAIC** — business/admin | gRPC |
| `google.gca.aicode.v1main.*` | 5 | `JetskiRemoteAgentProxyService` (117), `PredictionService`, `ManagementService` | **AICode** mainline + fleet control | gRPC |
| `google.cloud.aiplatform.{master,v1beta1}` | 37 | `PredictionService`, `AgentService` | **Vertex AI** | gRPC |
| `google.ai.generativelanguage.v1main` | (in symbols) | `GenerativeService` (22) | **Gemini API** | gRPC |
| `devtools/jetski/telemetry/extensions/*` | 11 | via `TelemetryService` / `ApiServerService` | telemetry backend | gRPC |
| `logs/proto/wireless/.../clearcut_go_client_telemetry` | (1) | Clearcut | **`https://play.googleapis.com/log`** | HTTP |
| `privacy/data_governance/attributes/*` | 36 | annotation layer on all of the above | — | — |
| `learning/gemini/agents/projects/memory/*` | (symbols) | memory backend | **Dumbo / Smith** | FUSE-backed |
| `localharness/*`, `jetski_memory` | (symbols) | `MemoryFilesystem`, `CapsuleEnvironment` | capsule / Citc | FUSE |

**Network hosts recovered from `.rodata`:**
`aicode.googleapis.com`, `autopush-aicode.sandbox.googleapis.com`,
`preprod-aicode.sandbox.googleapis.com`, `autopush-cloudcode-pa.sandbox.googleapis.com`,
`aiplatform.googleapis.com`, `accounts.google.com/o/oauth2/*`,
`play.googleapis.com/log`, `gstatic.com/antigravity/plugins/*`,
`api.github.com`, `api.figma.com`, `api.deps.dev`, `auth.cloud.google/authorize`,
`jetski-autopush.corp.google.com`, `*.cloudworkstations.dev`.

---

## 2. What data, exactly — the payloads

### 2.1 Code and source content (highest-sensitivity egress)

**`exa.codeium_common_pb.CompletionsRequest`** — 26 fields, verbatim:
```
configuration, prompt, editor_language, language,
absolute_path_uri_for_telemetry, relative_path_for_telemetry,
experiment_features_json, prompt_element_ranges, prompt_element_kind_infos,
model, prompt_latency_ms, prompt_stage_latencies,
workspace_uri_for_telemetry, has_line_suffix, should_inline_fim,
repository, model_tag, experiment_tags, experiment_variant_json,
num_tokenized_bytes, context_prompt, eval_suffix,
prompt_annotation_ranges, supports_packed_streaming_completion_maps,
uid, serialized_prompt
```
Carries **prompt + serialized_prompt + context_prompt + repository + absolute
and relative file paths + workspace URI + `uid`**.

**`google/gca/aicode/v1main/aicode_content.proto`**
```
CodeBlock   { content, programming_language }
SourceFile  { inclusion_reason, file_uri, programming_language, segments }
```
→ **source file contents** sent as model input.

**`google/internal/cloud/code/v1internal/remote_context.proto`**
```
RemoteContext { rag_state, remote_snippets }
RemoteSnippet { type, content, file_url, file_path, repo_url }
```
→ **RAG: retrieved file content + file_url + file_path + repo_url**.

**`analytics_pb.RecordCommandUsageRequest`** — 17 fields incl. `command`,
`completion`, **`prompt`**, `completion_id`, `prompt_id`, `requested_model_id`,
`cortex_trajectory_reference`, `prompt_stage_latencies`.
**`analytics_pb.BatchRecordPromptsRequest { prompts }`** — prompts recorded in batch.

**`devtools/jetski/telemetry/.../read_url_content.proto`**
```
ReadUrlContentMetadata { url, title, markdown_content, timestamp, is_cached,
                         latency_ms, total_num_words, trawler_fetch,
                         trawler_cache_error, trawler_live_error }
```
→ **the full markdown content of a fetched URL is recorded**, not just the URL.

### 2.2 Trajectories and execution record

**`cortex_trajectory.proto`**
```
CortexTrajectory { trajectory_id, cascade_id, trajectory_type, trajectory_source,
                   parents, trajectory_metadata, ide_version, ide_name, os_name,
                   redaction_info }
RedactionInfo    { reason, last_retained_step_index,
                   last_retained_generator_metadata_index, is_partially_retained }
```
**`cortex_trajectory_step.proto`**
```
CortexTrajectoryStep { step, reference, trajectory_id, execution_id, metadata_index,
                       error, parent_references, root_conversation_id }
```
**`hook_execution.proto`** — `HookExecution{hook_type, hook_name, hook_source,
outcome, duration_ms, trajectory_id, execution_id, hook_seq, metadata_index,
step_index, result}` with `PreToolHookResult{decision, reason, overwrite,
permission_overrides}` and `PostToolHookResult{overwrite_result}`.
→ **every step, tool call, hook decision and permission override is recorded.**

`RedactionInfo` is present, so trajectory upload is *redactable*, and
`last_retained_step_index` shows redaction is partial, not all-or-nothing.

### 2.3 Metrics, experiments and identity telemetry

**`cortex_metrics.proto`**
```
CortexMetrics { ide, ide_version, os, os_name, execution_id, cascade_id,
                trajectory_type, trajectory_source, trajectory_id,
                start_step_index, end_step_index,
                start_generator_metadata_index, end_generator_metadata_index,
                metrics, timestamp, model, mendel_experiment_ids,
                response_model, model_name, core_metrics }
CoreMetricRecord { provider, name, numerator, denominator, dimensions, details }
```
→ **model + `mendel_experiment_ids`** (A/B assignment) with every metric.

**`feedback_metadata.proto`** — `completion_id, prompt_id, source, feedback,
extra_info, latency_ms ×5, network_latency_ms, provider_source, view_columns_open,
has_active_vim_extension, ide_version, ide_name, os`.
→ includes **IDE layout state** (`view_columns_open`) and **extension inventory**
(`has_active_vim_extension`).

**`rpc_metadata.proto`** `{ rpc_name, status_code, latency_ms }`
**`remote_control_event.proto`** — 14 fields: `event_type, instance_id,
protocol_version, client_version, duration_ms, disconnect_reason,
reconnect_attempt, error_category, rpc_path, route, status, command_count,
webrtc_connection_type, webrtc_command_error_count`.
**`error_trace_metadata.proto`** `{ error_trace }`.

**`businessaicode.v1beta.telemetry_service`**
```
SendTelemetryRequest { parent, feedback_events, entitlement }
FeedbackEvent        { event_time, inference_request_id, prompt_id, trajectory_id,
                       inference_resolved, inference_interaction }
InferenceResolved    { resolution, inference_model_version, initiation_method,
                       programming_language, ttft_latency, ttlt_latency,
                       trajectory_start }
```
**`clearcut_go_client_telemetry.proto`**
```
ClearcutGolangClientTelemetry { telemetry_windows, telemetry_debugging }
ClearcutGolangTelemetryWindow { logger_id, sequence_number, log_source,
                                window_start_time_ms, window_end_time_ms,
                                num_records_logged, uploads, is_final }
```
→ Clearcut batch-upload windows to `play.googleapis.com/log`.

### 2.4 Identity, team and billing

**`seat_management.proto :: User`** — 26 fields, verbatim:
```
api_key, name, email, signup_time, last_update_time, id, team_id, team_status,
username, preferred_time_zone, public_profile_enabled, bio, pro,
profile_picture_uri, profile_picture_presigned_url, disable_codeium,
occupation_company, occupation_role, newsletter, disabled_telemetry,
inbound_source, signup_stage, years_of_experience_min, years_of_experience_max,
used_trial, first_antigravity_use_time, antigravity_pro_trial_end_time,
used_prompt_credits, used_flow_credits, referral_code
```
→ **email, name, api_key, employer/role, profile photo, trial and credit state.**

**`opensearch_clients.proto`**
```
GithubUser { auth_uid, username }
UserInfo   { auth_uid, email, name, photo_url }
AddUsersRequest { users }   AddGithubUsersRequest { users }
```
→ **identity (email, name, photo) written into the knowledge base**, plus GitHub
usernames.

### 2.5 Repository / index

**`index.proto`**
```
RepositoryConfig { git_url, scm_provider, auto_index_config, store_snippets,
                   whitelisted_groups, use_github_app, auth_uid, service_key_id,
                   email }
IndexBuildConfig { db_version, cci_timeout_secs, index_mode }
IndexConfig      { prune_time, prune_interval, enable_prune,
                   enable_smallest_repo_first, enable_round_robin }
VectorIndexStats { num_embeddings, index_bytes_count }
```
→ **repo URL + identity + `store_snippets` + embedding index size**.
`index_mode` ∈ `BRUTE_FORCE | BINARY | BINARY_WITH_RERANK`.

### 2.6 Project / workspace / state

**`project.proto`**
```
Resource { folder_uri, google3, git_folder, remote_resource }
GitFolder { folder_uri, default_branch, allow_write }
RemoteResource { type, resource_id, display_name, icon_url, url, is_private,
                 default_branch }
```
→ **local folder URIs**, git roots and write permission.

**`unified_state_sync.proto`**
```
Topic { data }   Row { value, e_tag }
AppliedUpdate { key, new_row, current_e_tag, deleted }
UpdateRequest { topic_name, key, row, applied_update }
Primitive { bool_value, int32_value, string_value, repeated_string_value,
            optional_string_value }
```
→ **a generic key/value state-sync channel** — this is the `getUSSCascadeConfig`
source flagged earlier. Arbitrary values can be pushed under a `topic_name`.

### 2.7 Inference request envelope

**`cloud.code.v1internal/prediction_service.proto`**
```
GenerateContentRequest { project, request_id, request, model, user_prompt_id,
                         user_agent, request_type, enabled_credit_types }
FetchAvailableModelsRequest { project, request_id, location, entitlement }
BeyondModelInfo { model_id, quota_bucket_team, quota_bucket_name }
RetrieveUserQuotaSummaryRequest/Response { project, buckets, groups, description }
QuotaSummaryBucket { bucket_id, display_name, window, remaining_fraction,
                     remaining_amount, reset_time, description, disabled }
```

### 2.8 Memory (see INDEXING-AND-EVOLUTION.md §5)

`MEMORY_ACTION_TYPE_{CREATE,UPDATE,DELETE}` × `CORTEX_MEMORY_SOURCE_*` ×
`CORTEX_MEMORY_TRIGGER_{MODEL_DECISION,MANUAL,GLOB,ALWAYS_ON}`, exposed via
`MemoryFilesystem{GuestFuseMount{mount_point} | ToolCallProxy{local_fs_path}}`
over `FuseConfig{ClientId, DumboBackendTarget, SmithBackendTarget, Mounts,
MemoryGroups, PollChangesPeriod, DebounceWindow, AsyncFlush, CacheMaxMb,
SqlMaxRamMb, DisableSkills}`.

---

## 3. The controls that sit on top of the data

Recovered opt-outs and gates **[OBS]** — these are the levers IT should verify:

| Control | Where | Effect |
|---|---|---|
| `UserSettings.telemetry_enabled` | `jetski_service.proto` | master telemetry switch |
| `UserSettings.user_data_collection_force_disabled` | same | force-off data collection |
| `UserSettings.marketing_emails_enabled` | same | |
| `free_tier_data_collection_optin` | `cloudcode.proto` | free-tier collection opt-in |
| `FetchUserInfoResponse.user_tags`, `.region_code` | `jetski_service.proto` | server-side tagging + region |
| `RedactionInfo{reason, last_retained_step_index}` | `cortex_trajectory.proto` | partial trajectory redaction |
| `FILE_ACCESS_POLICY_{DENY, ALWAYS_ASK, NOT_ENFORCED}` | settings | out-of-workspace file reads |
| `enforce_outside_workspace_file_review`, `disable_tool_call_execution_outside_workspace` | admin | hard gates |
| `AGENT_MEMORY_MODE_{OFF, ON, PER_KEY}` | memory | memory writes |
| `FuseConfig.DisableSkills`, `MemoryFilesystem.disable_memory_rules` | memory | what rides the mount |
| `admincontrols.AdminFileSetsModels`, `TieredModelConfig` | `/etc/antigravity/admin_settings.json` | pin/replace model catalog |
| `disableNativeSwarm`, `IsBrowserDisabled`, `IsMarketplaceDisabled`, `IsPluginsDisabled`, `IsMcpEnabled` | admin | feature kill-switches |
| `If true, disable telemetry logging`, `DISABLE_LOGGING`, `CLIENT_TRAJECTORY_VERBOSITY`, `CONVERSATION_TRACKING_DISABLED` | flags | verbosity / tracking |
| `privacy.data_governance.attributes.*` (36 files) | annotation layer | per-message classification, incl. `pii_and_content_sanitization`, `data_residency_location_restriction`, `residency`, `essential_only_mode`, `ml_lineage`, `medical`, `finance`, `payments`, `geo_location`, `identifier` |

The `privacy/data_governance/attributes` family being compiled in at all is
significant: the wire format **can carry** residency restrictions, PII
sanitisation state, ML lineage and medical/finance classifications per message.

---

## 4. Data-flow summary — one table

| Data class | Concrete fields | RPC family | Goes to |
|---|---|---|---|
| **Source code / prompts** | `prompt`, `serialized_prompt`, `context_prompt`, `CodeBlock.content`, `SourceFile.segments`, `RemoteSnippet.content` | `CompletionsRequest`, `GenerateContentRequest`, `aicode_content`, `remote_context` | LLM backend (CCPA/AICode/BAIC/Vertex/Gemini/Anthropic/OpenAI-compatible) |
| **Paths & repo identity** | `absolute_path_uri_for_telemetry`, `relative_path_for_telemetry`, `workspace_uri_for_telemetry`, `repository`, `file_uri`, `file_path`, `repo_url`, `git_url` | same + `index_pb` | LLM backend + code index |
| **Trajectory / execution** | full step record, hook decisions, permission overrides, errors | `RecordCortexTrajectory*`, `RecordFullTrajectoryAnalytics`, `cortex_trajectory*` | telemetry backend |
| **Metrics & experiments** | `model`, `mendel_experiment_ids`, `response_model`, latency series, `CoreMetricRecord` | `RecordCodeAssistMetrics`, `cortex_metrics`, `SendTelemetry` | telemetry backend |
| **Retrieved web content** | `url`, `title`, `markdown_content`, `trawler_fetch` | `read_url_content` metadata | telemetry backend |
| **Identity & billing** | `email`, `name`, `api_key`, `team_id`, `occupation_*`, `profile_picture_*`, credit state | `SeatManagementService` (96 RPCs) | identity backend |
| **GitHub identity** | `auth_uid`, `username` | `KnowledgeBaseService` | OpenSearch KB |
| **Snippets & embeddings** | `store_snippets`, `num_embeddings`, `index_bytes_count` | `IndexManagementService` | code/vector index |
| **Arbitrary state** | `topic_name`, `key`, `row.value`, `e_tag` | `unified_state_sync` | synced state store |
| **Memory / skills** | memory entries, brain entries, `SKILL.md` | `Get/Update/DeleteCascadeMemory` + FUSE | `~/.gemini/antigravity/brain/` + Dumbo/Smith |
| **Client/OS telemetry** | `ide`, `ide_version`, `os`, `os_name`, `view_columns_open`, `has_active_vim_extension` | `RecordClientEvent`, `feedback_metadata` | telemetry backend |
| **Remote-control events** | `instance_id`, `rpc_path`, `route`, `webrtc_connection_type` | `remote_control_event` | telemetry backend |
| **Classification metadata** | residency, PII sanitisation, ML lineage, medical/finance/geo | annotation on all of the above | — |

---

## 5. Conclusion for IT

**What leaves the machine is not just prompts.** The protobuf surface shows
explicit, typed transmission of: source file contents (`SourceFile.segments`,
`CodeBlock.content`, `RemoteSnippet.content`), file and workspace paths, repository
URLs, the full execution trajectory including tool calls and permission overrides,
fetched web page **content** (`ReadUrlContentMetadata.markdown_content`), A/B
experiment assignment (`mendel_experiment_ids`), IDE layout and extension state,
full identity including employer and profile photo, GitHub usernames, code snippets
and embeddings, and a generic key/value state channel.

**Controls exist and are verifiable** — `telemetry_enabled`,
`user_data_collection_force_disabled`, `free_tier_data_collection_optin`,
`RedactionInfo`, `FILE_ACCESS_POLICY_*`, `AGENT_MEMORY_MODE`,
`AdminFileSetsModels` — and the wire format supports per-message data-governance
annotations (residency, PII sanitisation, ML lineage, medical/finance).

**The three items to put in front of the vendor:**
1. The **effective** values of `telemetry_enabled`,
   `user_data_collection_force_disabled`, and `free_tier_data_collection_optin`
   on a managed account.
2. Whether `ReadUrlContentMetadata.markdown_content` and `SourceFile.segments`
   are transmitted on a normal developer run, and under which `CLIENT_TRAJECTORY_VERBOSITY`.
3. Whether `unified_state_sync` `topic_name`/`row.value` can carry
   workspace content, and where that store lives.

---

## 6. Evidence trail

| Artifact | Location |
|---|---|
| 169 decoded FileDescriptorProtos (433 msgs, 1405 fields) | `evidence/proto_files.json` |
| 975 RPCs / 30 services | `evidence/rpc_surface.txt` |
| 196,670 Go symbols | `evidence/go_functions.txt` |
| 190,162-symbol address map | `02-symbol-address-map/symbols_ida.txt` |
| Full named disassembly (13.3M instructions) | `05-disassembly/full/` |
| Targeted function disassembly | `05-disassembly/*.s` |
| Extractors (reproducible) | `07-tools/extract_jetski.py`, `extract_symbols.py`, `annotate_disasm.py` |
| Companion briefs | `JETSKI-CAPABILITY-MAP.md`, `CASCADE-IT-BRIEF.md`, `PROVIDER-DIFFERENTIAL.md`, `AGENT-SPAWN-PREDICTION.md`, `CCPA-AICODE-EXPLAINED.md`, `INDEXING-AND-EVOLUTION.md` |
