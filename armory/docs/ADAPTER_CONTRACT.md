# Safe Arsenal Expansion Contract

Adding a directory does not make it an MCP tool. Every callable capability requires:

1. **Review**: project kind, platform class, MITRE ATT&CK / NIST SP 800-115 taxonomy, exact command/API operation, runtime prerequisites, source commit, authorization scope, side effects, network destinations, credentials, and safe defaults.
2. **Typed schema**: bounded variables, formats, enums where possible, and `additionalProperties: false`. No arbitrary subprocess argv from agent code.
3. **Controlled target extraction**: resolve the destination (`Policy.authorize_target`), route validation via `Capability.target_kind` (`none` | `http_uri` | `tcp_endpoint` | `host_or_ip`), normalize IPv4/IPv6 host:port cleanly, and bind an HMAC-SHA256 single-use authorization receipt to the exact capability, normalized target, resolved IP set, and expiry. DNS changes invalidate the receipt.
4. **Robot-safe execution**: fixed immutable argv arrays (`subprocess.run` without shell). No persistent subprocesses in metadata or normal scan classes.
5. **Containment**: externally enforced egress worker for network actions, resource/time/output limits (`Capability.max_timeout`, QuickJS memory/stack/timeout/call budgets), private `0700` scratch workspace, unprivileged user, no Docker socket, and pinned reviewed binaries/templates.
6. **Evidence**: durable job lifecycle events (`queued -> running -> artifact_written -> succeeded|failed|cancelled` in SQLite `events`), `0600` `result.json` workspace artifacts surfaced in `Jobs.get()` with `size_bytes`/`sha256` and read via `Jobs.read_artifact()` (`O_NOFOLLOW` + session ownership), and consistent per-session audit trails. No fabricated datasets, stub adapters, or placeholder outputs.
7. **Verification**: offline/loopback automated tests (`pytest -v -W error`) covering command/policy boundaries, cancellation/timeout, transport auth/framing, and real data-backed adapters.

Controllers are separate explicit integrations using authenticated APIs and least-privilege users. A read-only report is not a foothold. Listener lifecycle, route changes, payload generation, remote execution, and implant tasking require distinct acknowledged permissions.

The acquisition pipeline (`acquire.py`, wired via `armory source add|verify|list`) never auto-pulls upstream changes, executes `setup.py`, or auto-initializes submodules by default. Operators pass an HTTPS URL on an allowed host (`github.com` / `gitlab.com`) and an immutable 40-character commit SHA; Git runs with `protocol.version=2`, `protocol.file.allow=never`, `protocol.ext.allow=never`, and `core.symlinks=false`, and optional `--init-submodules` validates every `.gitmodules` URL against the same HTTPS host allowlist first.

## Architectural Map

- `models.py`: canonical 35-project `CATALOG_SPECS`, Librarian taxonomy types (`Kind`, `PlatformClass`, `NistPhase`, `TargetKind`, `ProjectStatus`, `RuntimeStatus`, `ReviewState`, `ExecutionMode`), validation sets, and strict Pydantic `Project` (including `commit`) / `Capability` (including `target_kind`) contracts.
- `registry.py`: non-crashing static project discovery (`strict=False` default), pure-Python `.git/HEAD`+refs+`packed-refs` commit reader and `.git/config` upstream reader (zero subprocesses), case-exact symlink-safe README indexing, `shutil.which()` prerequisite probing, taxonomy-filtered `search()`, `list_capabilities()`, `capability_view()`, and bounded `read_doc()`.
- `docs_manifest.py`: unified machine-readable manifest and `EXPANSION_CONTRACT` exporter used by `armory manifest [--output]` and `armory.catalog.manifest()`.
- `policy.py`: signed, short-lived, single-use target/capability/DNS-bound receipt issuance and verification (`verify_receipt` + egress gate in `authorize`) with `target_kind` routing (`http_uri`, `tcp_endpoint`, `host_or_ip`).
- `storage.py`: SQLite WAL persistence (`jobs`, active `events` with migration, `receipts`, `acquisitions`, `audit`), atomic `request_cancel`, symlink-safe `secret()`, `list_acquisitions()`, and replay-safe UTC-normalized `consume_authorization()`.
- `jobs.py`: durable capability execution with `ThreadPoolExecutor`, lock-guarded future eviction, queued/running cancellation cleanup, `Capability.max_timeout` enforcement, `0600` `result.json` artifact persistence + `artifact_written` event, `list_artifacts()` SHA-256 manifest, and `O_NOFOLLOW` bounded `read_artifact()`.
- `service.py`: shared transport/Code Mode boundary (`catalog.*`, `docs.get`, `capabilities.list/get/call`, `jobs.get/cancel`, `artifacts.read`), strict binding validation, concurrency-bounded `execute()`, and live Registry-driven `plan()`.
- `sandbox.py` & `quickjs_worker.py`: isolated one-shot QuickJS child process (`-I -E`, `env={}`), `AsyncFunction`-compiled guest isolation with no leaked internal bindings, catchable host-error propagation, and TOCTOU-safe process-group teardown.
- `api.py`: official MCP low-level server exposing 7 stable tools (`armory_code_execute`, `armory_catalog_search` with taxonomy filters, `armory_capability_call`, `armory_job_get`, `armory_job_cancel`, `armory_engage`, `armory_engagement_plan`), per-session ephemeral owners, explicit `ArmoryError` surfacing, and `authorization.issued` auditing.
- `websocket_transport.py`: loopback-only authenticated WebSocket MCP transport with pre-upgrade HTTP 401/403 validation, duplicate-header fail-closed defense, RFC 6455 `1003`/`1009` frame rejection, TLS 1.2+ cert/key pairing validation, and correlated `ws-<id>` audit trails.
- `cli.py`: operator entry points (`init`, read-only `catalog` with taxonomy flags, read-only `manifest [--output]`, `engage`, `stdio`, `websocket`, `source add|verify|list`) with `ARMORY_ARSENAL` / upward root discovery and pre-Service validation.
- `acquire.py`: explicit commit-pinned HTTPS Git acquisition (`Sources.add` / `Sources.verify` / `Sources.list`) with failure cleanup and protocol restrictions.
- `errors.py`: safe-to-return `ArmoryError` boundary exception.
- `adapters/`: extensible `AdapterRegistry` (`__init__.py`) registering all 15 real adapters: repository-backed offline adapters (`offline.py`: Argus x3, Signatures x2, APTS x2, Detections x3, Landscape x1, Impacket x1), pure-Python inspection & offline Nuclei planning (`inspect.py`: `ArsenalProjectInspector`, `NucleiPlanAdapter`), and gated `NucleiWeb` (`nuclei.py`).
