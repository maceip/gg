# Jet Ski — reverse-engineering artifacts

Source: `/Applications/Antigravity.app/Contents/Resources/bin/language_server`
(Mach-O 64-bit arm64, 205,328,064 bytes, Go 1.28 `cl/1012564305 +298f53e483`,
build flags `X:fieldtrack,boringcrypto,simd,nogolistexportnewformat`).
App bundle: `com.google.antigravity` 2.32.1.

All artifacts are static-analysis output. Nothing was executed.

---

## This copy

This repository is the publishable export of a private working archive; the
layout is unchanged. The source binary itself is not copied in (it stays in
the installed app bundle), and `13-reconstituted/` is hand-written,
from-scratch Go implementing the behaviors recovered below — the module
path `google3/third_party/jetski` preserves the recovered internal import
prefix for fidelity. A handful of oversized or binary items are omitted;
`MANIFEST-EXCLUSIONS.md` lists each one and why.

---

## 01-go-symbol-recovery/
Go function names recovered from the runtime's `funcnametab` (the Mach-O symbol
table is stripped; the pclntab cannot be).

| File | Contents |
|---|---|
| `go_functions.txt` | **196,670** qualified Go symbol names |
| `go_packages.txt` | 8,726 packages with symbol counts |
| `decision_functions.txt` | 43,883 symbols filtered to decision-relevant keywords (model, cloud, quota, monitor, policy, agent, swarm, telemetry, ...) |

## 02-symbol-address-map/
The disassembly-grade artifact: name → virtual address → size.

| File | Contents |
|---|---|
| `symbols_ida.txt` | 190,162 lines, `0xADDR  SIZE  name` — importable into Ghidra / IDA / Binary Ninja |
| `symbols.csv` | same, CSV: `address,size,name` |

Derived from the pclntab `ftab` (`entryoff` + `_func.nameOff`). Every one of the
190,162 functions declared by the binary's own `pcHeader` is present.

## 03-api-schema-recovery/
Embedded protobuf `FileDescriptorProto` blobs decoded out of the binary's
`rawDesc` literals.

| File | Contents |
|---|---|
| `proto_files.json` | **169** `.proto` files with package, messages, fields, enums, services |
| `api_surface.txt` | the service/RPC view of those descriptors |
| `key_messages.txt` | messages whose names/fields match decision-relevant keywords, with field numbers and types |

## 04-rpc-surface/
`rpc_surface.txt` — **975 RPC methods across 30 services**, recovered from the
generated gRPC handler symbols (`_Service_Method_Handler`).
Counts: LanguageServerService 374, JetskiRemoteAgentProxyService 117,
ApiServerService 114, SeatManagementService 96, ExtensionServerService 53,
PredictionService 37, GenerativeService 22, JetskiService 21, ...

## 05-disassembly/
Instruction-level ARM64 disassembly of the key decision functions, plus
`full/` — the whole-binary `__TEXT,__text` disassembly in slices with an
IDA-importable symbol index.

Per function: `<name>.s` (llvm-objdump listing; the raw code bytes sliced
from `__TEXT,__text` that produced it are kept only in the private archive —
see `MANIFEST-EXCLUSIONS.md`).

Disassembled:
| Function | Size | Why |
|---|---:|---|
| `gdm/.../jetski.inferModelTierFromName` | 384 B | how a model name becomes a tier |
| `cortex/modelutils.ResolveModelTierFromConfig` | 368 B | tier resolution from config |
| `cortex/modelutils.ParseModelTier` | 288 B | tier string parsing |
| `gateway.(*AuthProvider).fetchRemoteModelCatalog` | 2112 B | Tier-2 remote catalog fetch |
| `gateway.applyConfiguredModelTiers` | 832 B | admin tier override applied |
| `gateway.buildDefaultGatewayCatalog` | 192 B | Tier-4 built-in fallback |
| `admin_controls.(*Manager).OverrideCascadeConfig` | 1296 B | enterprise override of the whole Cascade config |
| `policyguardian/fastpath.classifyShell` | 704 B | deterministic shell classifier |
| `deterministic_vetting_configs.appendFileWriteDestructionCheck` | 1712 B | file-write destruction veto |
| `subagents.(*ProtoStoreSubagentHub).MarkKilled` | 672 B | terminal agent kill |

**Note on the source binary:** it is not copied here (205 MB) — it stays at
`/Applications/Antigravity.app/Contents/Resources/bin/language_server`. In
this public copy the raw `.bin` code slices and the two >100 MB full
listings (`full/10-third_party.s`, `full/12-go-stdlib-and-other.s`) are also
omitted — see `MANIFEST-EXCLUSIONS.md`; every listing that remains is
complete.

## 06-reports/
| File | Contents |
|---|---|
| `JETSKI-CAPABILITY-MAP.md` | full capability map: naming, architecture, multi-provider inference, decision stack, API surface, egress, agent allocation |
| `CASCADE-IT-BRIEF.md` | Cascade-focused brief for IT: CascadeManager API, turn loop, egress path, admin levers, Jetbox summary, recommended controls |
| [WORKER-ROLES-AND-RULES.md](06-reports/WORKER-ROLES-AND-RULES.md) | Native swarm authority, Teamwork role catalog, role graphs, current-binary evidence and reconstitution gaps |
| [ORCHESTRATION-COMMAND-TRACE.md](06-reports/ORCHESTRATION-COMMAND-TRACE.md) | Current-build call trace for /teamwork, /swarm and /run-workflow; shared AgentManager, separate coordination and persistence |

## 07-tools/
Reproducible extractors (Python 3, stdlib only):
- `extract_jetski.py` — Mach-O section parse, pcHeader parse, package histogram, FileDescriptorProto decode
- `extract_symbols.py` — ftab parse → name/address/size symbol map

## 08-runtime-map/
Interactive data-flow map of the decision stack (where model choice, policy,
vetting, and telemetry branch). `runtime-map.png` is the rendered snapshot;
`build.js` + `shot.js` rebuild and re-shoot it.

## 10-prompt-templates/
Prompt and orchestration material recovered from the binary's data segment:
`autonomous_task_spec.md` (the self-contained task spec a spawned agent
receives), `critic_subswarms.md`, `deep_coder_coordinator.md`,
`handoff_protocol.md` + `handoff_types.txt`, `orchestration_strategy.md`,
`manage_subagents_schema.md`, `monitor_config_textproto.md`.

## 11-local-client/
Early Python client for the binary's local control plane — `demo_local.py`
driving `jetski_local`, with `test_jetski_local.py`.

## 12-harness/
**The reconstituted system.** The real `language_server` (2.41.1, the
installed build) run usable by our own agents — no stub injection. All
remote egress is contained and redirected to a local listener:

- `listener/` — Go (stdlib-only) local listener: SNI TLS with self-generated
  CA, OpenAI/Anthropic/Gemini wire endpoints proxying to an operator-owned
  upstream, pinned-model catalog discovery, gRPC/Connect/telemetry sinks,
  JSONL capture of everything the binary attempted.
- `containment/` — marked `/etc/hosts` redirect block (installs/removes
  byte-identically) + curated host list + `admin_settings.example.json`.
- `client/jetski_client.py` — Connect-JSON driver for the binary's local
  control plane (`localhost:5387`, `x-codeium-csrf-token`).
- `tests/` — 14 end-to-end tests; `analysis-2.41.1/` — refreshed extraction
  of the installed binary + `harness_facts.json` (every knob with verbatim
  evidence).

Model egress pins via the binary's own gateway env family
(`AGY_LLM_GATEWAY_URL/CA_CERT/MODELS/TIER_*` — recovered from 2.41.1 rodata).
See `12-harness/README.md` for the bring-up order (containment first).

## 13-reconstituted/
**The system itself, rebuilt in Go.** The reversed Go functions and methods
(stages 01–11 + the 2.41.1 re-extraction) reconstituted as real, modifiable,
debuggable Go source — module path `google3/third_party/jetski`, packages
1:1 with the recovered symbol prefixes:

- `cortex/` — engine + CascadeManager (real step loop with real gated tools:
  read/write/search/run_command, workspace-confined), modelutils tier
  ladder, config, trajectory, policyguardian (+`fastpath` from the
  disassembly), vetting judge, subagents (When-to-Spawn table, 128 cap,
  kill cascade), native swarm board (file-backed or a real `abb` server),
  remote-member task dispatch, plan/execute
- `gateway/` — the only model path: a direct HTTP model client speaking
  OpenAI-, Anthropic-, and Gemini-shaped endpoints; provider-qualified
  model ids and the recovered tier ladder resolve there
- `admin_controls/` — recovered settings schema + OverrideCascadeConfig
- `language_server/` + `cmd/jetskictl` — Connect-JSON control plane in the
  original's wire style (`/exa.language_server_pb.LanguageServerService/<Method>`
  + `x-codeium-csrf-token`), driven by the same agent clients as stage 12;
  `jetskictl member` runs the remote-worker role against an `abb` board
- 56 Go tests (ported semantics + end-to-end loop + live `abb` contract,
  race-clean) and a two-process remote-member demo — lead, remote member,
  real board, scripted model: `13-reconstituted/scripts/demo_remote_member.sh`

See `13-reconstituted/README.md`.


---

## Headline findings

1. **"Jetski"** is the internal codename for the agent core; `language_server` is it.
   "Sea-Doo" / "ski-doo" does not appear in the binary (0 hits).
2. **Inference is multi-provider, not Gemini-only.** The catalog contains
   `MODEL_CLAUDE_*` (incl. `_BYOK`, `_OPEN_ROUTER_BYOK`, `_DATABRICKS`),
   `MODEL_OPENAI_COMPATIBLE`, `MODEL_ANTHROPIC_*`, `MODEL_GOOGLE_GEMINI_INTERNAL_BYOM`,
   plus `MODEL_PLACEHOLDER_M1..M1650`. Full Anthropic wire codec
   (`anthropicconverter.ToAnthropicRequest`) and a vendored `openai_go/v3` SDK are compiled in.
3. **Model selection ladder:** Static → Gateway → CCPA → Gemini → Beyond providers,
   merged, then admin `TieredModelConfig` override, then quota/capacity check.
4. **Cascade** is the unit that runs work and calls out; Cortex is its execution engine
   and holds `model_api/backends/**` (the actual egress).
5. **975 RPCs / 30 services**, including `JetskiRemoteAgentProxyService` (117 methods)
   — a cloud-side management plane that can list/start/disable agents and read client storage.
6. **Enterprise control exists** at `/etc/antigravity/admin_settings.json`:
   pin the model catalog, force gateway-only egress, disable browser/marketplace/plugins/MCP,
   lock permission presets, override the entire Cascade config, disable multi-agent.
