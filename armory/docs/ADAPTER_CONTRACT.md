# Safe Arsenal Expansion Contract

Adding a directory does not make it an MCP tool. Every callable capability requires:

1. **Review**: project kind, platform class, MITRE ATT&CK / NIST SP 800-115 taxonomy, exact command/API operation, runtime prerequisites, source commit, authorization scope, side effects, network destinations, credentials, and safe defaults.
2. **Typed schema**: bounded variables, formats, enums where possible, and `additionalProperties: false`. No arbitrary subprocess argv from agent code.
3. **Controlled target extraction**: resolve the destination (`Policy.authorize_target`), normalize IPv4/IPv6 host:port cleanly, and bind an HMAC-SHA256 single-use authorization receipt to the exact capability, normalized target, resolved IP set, and expiry. DNS changes invalidate the receipt.
4. **Robot-safe execution**: fixed immutable argv arrays (`subprocess.run` without shell). No persistent subprocesses in metadata or normal scan classes.
5. **Containment**: externally enforced egress worker for network actions, resource/time/output limits (`Capability.max_timeout`, QuickJS memory/stack/timeout/call budgets), private `0700` scratch workspace, unprivileged user, no Docker socket, and pinned reviewed binaries/templates.
6. **Evidence**: true exit status, bounded durable job results (`Store` + `0600` `result.json` workspace artifacts via `Jobs.read_artifact` with strict session ownership and `O_NOFOLLOW`), and consistent per-session audit trails. No fabricated datasets or placeholder outputs.
7. **Verification**: offline/loopback automated tests (`pytest -v -W error`) covering command/policy boundaries, cancellation/timeout, transport auth/framing, and real data-backed adapters.

Controllers are separate explicit integrations using authenticated APIs and least-privilege users. A read-only report is not a foothold. Listener lifecycle, route changes, payload generation, remote execution, and implant tasking require distinct acknowledged permissions.

The acquisition pipeline (`acquire.py`, wired via `armory source add|verify`) never auto-pulls upstream changes, executes `setup.py`, or auto-initializes submodules by default. Operators pass an HTTPS URL on an allowed host (`github.com` / `gitlab.com`) and an immutable 40-character commit SHA; Git runs with `protocol.version=2`, `protocol.file.allow=never`, `protocol.ext.allow=never`, and `core.symlinks=false`, and optional `--init-submodules` validates every `.gitmodules` URL against the same HTTPS host allowlist first.

## Architectural Map

- `models.py`: canonical 35-project `CATALOG_SPECS`, Librarian taxonomy types (`Kind`, `PlatformClass`, `NistPhase`, `ProjectStatus`, `RuntimeStatus`, `ReviewState`, `ExecutionMode`), and strict Pydantic `Project`/`Capability` contracts.
- `registry.py`: non-crashing static project discovery (`strict=False` default), case-exact symlink-safe README indexing, `.git/config` upstream reading, `shutil.which()` prerequisite probing, paginated `search()`, and bounded `read_doc()`.
- `docs_manifest.py`: unified machine-readable manifest and `EXPANSION_CONTRACT` exporter used by `armory manifest` and `armory.catalog.manifest()`.
- `policy.py`: signed, short-lived, single-use target/capability/DNS-bound receipt issuance and verification (`verify_receipt` + egress gate in `authorize`).
- `storage.py`: SQLite WAL persistence (`jobs`, `receipts`, `acquisitions`, `audit`), atomic `request_cancel`, symlink-safe `secret()`, and replay-safe UTC-normalized `consume_authorization()`.
- `jobs.py`: durable capability execution with `ThreadPoolExecutor`, lock-guarded future eviction, queued/running cancellation cleanup, `Capability.max_timeout` enforcement, `0600` `result.json` artifact persistence, and `O_NOFOLLOW` bounded `read_artifact()`.
- `service.py`: shared transport/Code Mode boundary with strict binding argument validation and concurrency-bounded `execute()`.
- `sandbox.py` & `quickjs_worker.py`: isolated one-shot QuickJS child process (`-I -E`, `env={}`), `AsyncFunction`-compiled guest isolation with no leaked internal bindings, catchable host-error propagation, and TOCTOU-safe process-group teardown.
- `api.py`: official MCP low-level server schemas, per-session ephemeral owners, explicit `ArmoryError` surfacing, and `authorization.issued` auditing.
- `websocket_transport.py`: loopback-only authenticated WebSocket MCP transport with pre-upgrade HTTP 401/403 validation, duplicate-header fail-closed defense, RFC 6455 `1003`/`1009` frame rejection, TLS 1.2+ cert/key pairing validation, and correlated `ws-<id>` audit trails.
- `cli.py`: operator entry points (`init`, read-only `catalog`/`manifest`, `stdio`, `websocket`, `source add|verify`) with `ARMORY_ARSENAL` / upward root discovery and pre-Service validation.
- `acquire.py`: explicit commit-pinned HTTPS Git acquisition (`Sources.add` / `Sources.verify`) with failure cleanup and protocol restrictions.
- `errors.py`: safe-to-return `ArmoryError` boundary exception.
- `adapters/`: extensible `AdapterRegistry` (`__init__.py`), repository-backed offline adapters (`offline.py`: `ArgusManifestValidator` & `LocalSignatureSearch` + Sigma YAML index), and gated `NucleiWeb` (`nuclei.py`).
