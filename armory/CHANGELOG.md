# Changelog

All notable changes to Armory are documented in this file.

## [0.1.0] - 2026-12-17

### Added — Full-Arsenal Librarian Architecture
- **35-Project Canonical Catalog & Pure-Python Git Probing**: All 35 non-excluded sibling repositories inventoried in `CATALOG_SPECS` with real `.git/config` upstreams, pure-Python 40-char `.git/HEAD`+refs+`packed-refs` commit SHAs, case-exact symlink-safe README indexing (`Adalanche/readme.MD`, `merlin/README.MD`), probed `shutil.which()` prerequisites, MITRE ATT&CK tactics/techniques, NIST SP 800-115 phase, `platform_class`, `review_state`, `execution_mode`, `runtime_status`, and explicit `unclassified_projects` exposure.
- **15 Real Capabilities (14 Ready Offline + 1 Gated Network, Zero Stubs)**:
  - `argus.validate_manifest`, `argus.list_benchmarks` (71 benchmarks + 10 threat-model apps + 1 range), `argus.inspect_benchmark`.
  - `signatures.search_local_log` (452 MIT + optional 166 AGPL rules, tier/framework/field filters, 31 Sigma YAML index), `signatures.list_rules`.
  - `apts.validate_harness` (3 harness schemas + SHA-256 `schemas.lock.json` verification), `apts.list_requirements` (173 OWASP APTS requirements).
  - `detections.search_iocs` (1,991 CSV rows), `detections.search_rules` (6 scopes), `detections.read_rule` (`O_NOFOLLOW` + `relative_to`).
  - `landscape.search` (bilingual `README.md` headings, pipe table rows, bullets).
  - `impacket.list_examples` (read-only AST/comment index of 70 `impacket/examples/*.py` scripts).
  - `arsenal.inspect_project` (pure-Python read-only structural/readiness inspection).
  - `nuclei.plan_web_scan` (offline bounded `NucleiWeb.command()` argv builder) and `nuclei.web_scan` (gated network capability).
- **Taxonomy Search & Expanded Code Mode QuickJS SDK**: Added `platform_class`, `mitre_tactic`, `mitre_technique`, `nist_phase`, `review_state`, `execution_mode`, and `project_id` filters to `Registry.search()` and `armory_catalog_search`; added `armory.capabilities.list/get`, `armory.jobs.cancel`, and filter-object `armory.catalog.search(...)` in QuickJS with closure isolation and catchable host-error propagation.
- **Active Job Lifecycle Events & Artifact Manifests**: Active SQLite `events` table (`queued -> running -> artifact_written -> succeeded|failed|cancelled`, `cancel_requested`) and `artifacts` manifest (`name`, `size_bytes`, `sha256`) returned by `Jobs.get()`, backed by `0600` `result.json` files and `O_NOFOLLOW` ownership-checked `Jobs.read_artifact()`.
- **Policy `target_kind` Routing & CLI Parity**: Added `target_kind` (`http_uri`, `tcp_endpoint`, `host_or_ip`) support with IPv6 bracket normalization, single-use UTC-sorted nonce replay rejection, and CLI subcommands `armory source list`, `armory manifest --output`, `armory catalog` taxonomy flags, and `armory engage`.
- **Packaging & Licensing**: Added Apache License Version 2.0 (`LICENSE`) referenced in `pyproject.toml`.

### Security & Reliability Hardening (Waves 1–4)
- **WebSocket Transport**: Fail-closed pre-upgrade HTTP 401/403 authentication and Origin validation, duplicate `Origin`/`Authorization` header rejection, RFC 6455 close codes `1003` (binary) and `1009` (`>1 MB` UTF-8), TLS 1.2+ cert/key pairing and invalid-PEM handling, `localhost` loopback support, and correlated `ws-<id>` audit trails.
- **QuickJS Sandbox**: Eliminated `BOOT.replace()` string splicing in favor of `AsyncFunction` compilation, deleted bootstrap globals, null-prototype result envelopes, sanitized `__fatal`, JSON-envelope host error propagation into guest `try/catch`, and TOCTOU-safe process-group teardown.
- **Storage, Jobs & Acquisition**: Atomic `request_cancel` audit+status commit, symlink-safe `Store.secret()` (`O_NOFOLLOW` + `fchmod`), `Jobs.running` eviction, queued job cancellation cleanup, `Capability.max_timeout` enforcement, commit-pinned `Sources.add/verify/list` with `protocol.file.allow=never` / `protocol.ext.allow=never` / `core.symlinks=false` and `.gitmodules` host allowlist validation.
