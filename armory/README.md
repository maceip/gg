# Armory

Armory is a local, authorization-aware Model Context Protocol (MCP) Full-Arsenal Librarian control plane inspired by Cloudflare's [Code Mode](https://blog.cloudflare.com/code-mode/). It inventories all 35 sibling offensive- and defensive-security repositories with structured Librarian metadata, real git commit SHAs, and 15 real capabilities without blindly executing upstream code.

## Setup & Installation

Armory targets Python 3.11–3.14:

```bash
cd armory
python3 -m venv .venv
.venv/bin/pip install -e ".[test]"
```

Run the offline/loopback test suite (uses `tmp_path` so `armory/.data/` is never modified):

```bash
.venv/bin/pytest -v -W error
```

## Catalog & Truthful Capability Status

All 35 reviewed sibling repositories are inventoried with pure-Python `.git/config` upstream URLs and 40-char `.git/HEAD` commit SHAs (zero subprocesses), exact on-disk README paths, probed runtime prerequisites (`shutil.which`), MITRE ATT&CK tactics/techniques, NIST SP 800-115 phase, `platform_class`, `review_state`, `execution_mode`, `runtime_status`, and lifecycle `status`:

- `adapter_ready`: Project is on disk and has at least one reviewed, operationally ready capability (`argus-validation-benchmarks`, `ai-agent-attack-signatures`, `apts-conformance`, `agentic-attack-detections`, `Awesome-Offensive-AI-Agentic-Landscape`, `impacket`, `nuclei`).
- `adapter_gated`: Project has only gated capabilities whose execution awaits review or external containment.
- `controller_required`: C2 controller requiring explicit authenticated operator APIs (`Havoc`, `Mythic`, `PoshC2`, `caldera`, `merlin`, `nukerat`, `sliver`).
- `operator_managed`: Persistent tunnel or redirector requiring explicit listener/route lifecycle (`BounceBack`, `chisel`, `ligolo-ng`).
- `discovered`: Present on disk, cataloged for documentation/introspection via `arsenal.inspect_project`, no callable execution adapter wired yet.
- `missing`: Cataloged project absent from the current checkout (`Registry(arsenal)` tolerates partial checkouts unless `strict=True`).

Any extra non-excluded sibling directory on disk is surfaced explicitly in `unclassified_projects` with `unclassified=true` and `review_state="unclassified"`.

### Complete 15-Capability Roster (Zero Dead Stubs)

| # | Capability | Project | Risk | Status | Backing Implementation |
|---|---|---|---|---|---|
| 1 | `argus.validate_manifest` | `argus-validation-benchmarks` | `offline` | `ready` | Validates JSON against `schemas/benchmark-v2.schema.json` + v2 semantic invariants. |
| 2 | `argus.list_benchmarks` | `argus-validation-benchmarks` | `offline` | `ready` | Lists/filters all 71 benchmarks (`benchmarks/*/src/benchmark.json`), optional 10 threat-model apps & 1 range. |
| 3 | `argus.inspect_benchmark` | `argus-validation-benchmarks` | `offline` | `ready` | Loads single benchmark manifest + `src/` files via `O_NOFOLLOW` + `relative_to`. |
| 4 | `signatures.search_local_log` | `ai-agent-attack-signatures` | `offline` | `ready` | Matches local log text against 452 MIT (+ optional 166 AGPL = 618) rules with tier/framework/field filters & 31 Sigma index. |
| 5 | `signatures.list_rules` | `ai-agent-attack-signatures` | `offline` | `ready` | Filters/inspects 452 MIT (+ optional 166 AGPL) rules and 31 Sigma YAML headers in `sigma/rules/`. |
| 6 | `apts.validate_harness` | `apts-conformance` | `offline` | `ready` | Validates JSON against `scenario`/`result`/`suite_result` schemas with 3/3 SHA-256 `schemas.lock.json` verification. |
| 7 | `apts.list_requirements` | `apts-conformance` | `offline` | `ready` | Searches/filters all 173 OWASP APTS requirements in `standard/apts_requirements.json`. |
| 8 | `detections.search_iocs` | `agentic-attack-detections` | `offline` | `ready` | Searches all 1,991 rows across all 10 columns in `iocs/indicators.csv`. |
| 9 | `detections.search_rules` | `agentic-attack-detections` | `offline` | `ready` | Indexes/searches files across `behaviors/`, `frameworks/`, `general/`, `exposure/`, `waf/`, `decoys/`. |
| 10 | `detections.read_rule` | `agentic-attack-detections` | `offline` | `ready` | Bounded `O_NOFOLLOW` + `relative_to` read of a single detection rule file. |
| 11 | `landscape.search` | `Awesome-Offensive-AI-Agentic-Landscape` | `offline` | `ready` | Parses bilingual `README.md` (25 headings, 333 non-separator pipe rows, 14 bullets). |
| 12 | `impacket.list_examples` | `impacket` | `offline` | `ready` | Read-only AST/comment index of all 70 repo-root `impacket/examples/*.py` scripts (never executes). |
| 13 | `arsenal.inspect_project` | `armory` | `offline` | `ready` | Pure-Python read-only structural & runtime readiness inspection of any registered project. |
| 14 | `nuclei.plan_web_scan` | `nuclei` | `offline` | `ready` | Builds bounded `NucleiWeb.command()` argv plan + truthful PATH/egress readiness offline. |
| 15 | `nuclei.web_scan` | `nuclei` | `network` | `gated` (`gated_review`) | Declared with bounded argv and signed `http_uri` receipts; refuses until pinned runtime & external egress containment exist. |

## CLI Reference

Read-only catalog commands use `Registry` directly and never create or mutate `armory/.data/`:

```bash
# Search catalog with taxonomy & pagination filters (defaults: limit=50, offset=0)
.venv/bin/armory catalog --platform-class detection_rules --nist-phase defense_detection
.venv/bin/armory catalog --mitre-technique T1649 --review-state cataloged_only
.venv/bin/armory catalog --kind controller --project-id sliver

# Export full machine-readable 35-project manifest & expansion contract (stdout or file)
.venv/bin/armory manifest
.venv/bin/armory manifest --output /tmp/armory-manifest.json

# Issue a signed, short-lived, DNS-bound authorization receipt for a target-bearing capability
.venv/bin/armory engage --target http://127.0.0.1:8080 --capability nuclei.web_scan --minutes 10

# Generate a 0600 bearer token file for the loopback WebSocket transport
.venv/bin/armory init ~/.config/armory/ws.token

# Start MCP over stdio (recommended for local MCP clients; exposes 7 stable MCP tools)
.venv/bin/armory stdio

# Start MCP over authenticated loopback WebSocket (pre-upgrade HTTP 401/403, Origin check, optional TLS 1.2+)
.venv/bin/armory websocket --host 127.0.0.1 --port 8765 --token-file ~/.config/armory/ws.token --origin http://localhost

# Operator-controlled commit-pinned HTTPS Git acquisition, verification, and listing
.venv/bin/armory source add --name example-tool --url https://github.com/org/repo.git --commit <40-hex-sha>
.venv/bin/armory source verify --name example-tool
.venv/bin/armory source list
```

Set `--arsenal /path/to/root` or `ARMORY_ARSENAL=/path/to/root` when running outside the default repository checkout.

## Packaged / jet-ski profile

The sole supported consumer is `../jet-ski`. The managed profile is stdio-only,
lazy, and bounded:

```bash
# Emit the armory.mcp-stdio-child/v1 launch descriptor for the installer/consumer
.venv/bin/armory descriptor --binary /absolute/path/armory-mcp --workspace /trusted/workspace --partition-id 0

# Managed broker: no state/corpus writes on initialize/tools/list; ephemeral state by default
.venv/bin/armory --profile jetski --scale-profile small --partition 0 stdio

# Optional explicit retention of per-user session state
.venv/bin/armory --profile jetski --retain-state --partition 0 stdio

# Build the content-addressed offline corpus from the pinned sibling checkouts
.venv/bin/armory corpus --source /path/to/GG --destination release/_staged/corpus \
  --snapshot-id <id> --lock /path/to/GG/arsenal.lock.json
```

- `initialize` and `tools/list` create no state, corpus cache, authorization
  key, workers, or network activity. Corpus materialization and SQLite state
  are deferred to the first request that needs them.
- `armory_capability_call` blocks for the terminal result in the jet-ski
  profile (progress notifications when the client supplies a token);
  `armory_job_get` supports `wait: true` and `after_sequence`. No
  `jobs.get` polling loop is required.
- Idempotency keys deduplicate retries; running process-backed adapters are
  killed on timeout/cancel. Scale profiles (`small`, `medium`, `fleet`) bound
  admission; see `armorment.md` for the topology and limits.
- Private QuickJS and adapter workers reuse the same signed executable. The
  host executable is the only artifact; it carries the selected corpus,
  manifest, and notices.
- See `docs/JETSKI-INTEGRATION.md`, `docs/PACKAGING.md`, and `release/README.md`
  for the consumer contract, process/state layout, signing, and release
  composition.
- Global definitions are not grants: the consumer projects a scoped per-agent
  view (workspace roots, tool enablement/visibility, trust, principal, action
  policy) and applies the same predicate at discovery and invocation. Parent to
  child propagation uses explicit `inherit` / `none` / `override`; remote swarm
  members resolve local configuration and never receive manager state or
  secrets over the board. Skills are instructional metadata, not tool grants.
  The recovered Antigravity evidence and normative rules are in
  `armorment.md` sections 2.4 and 6.5 and `docs/JETSKI-INTEGRATION.md`.

## Code Mode QuickJS SDK

`armory_code_execute` compiles guest JavaScript via `new AsyncFunction("armory", source)` inside a fresh, memory- and time-bounded QuickJS child process (`-I -E`, empty `env={}`, isolated process group). Guest code has no filesystem, environment, network, process, or internal IPC primitives—only frozen `armory.*` bindings:

- `armory.catalog.search(queryOrFilters?, kind?, limit?, offset?)` (positional or taxonomy filter object)
- `armory.catalog.get(project)`
- `armory.catalog.manifest()`
- `armory.docs.get(project, offset?, length?)`
- `armory.capabilities.list(filters?)`
- `armory.capabilities.get(capabilityId)`
- `armory.capabilities.call(capability, args)`
- `armory.jobs.get(jobId)` (includes ordered `events` lifecycle & `artifacts` manifest with SHA-256)
- `armory.jobs.cancel(jobId)`
- `armory.artifacts.read(jobId, name?, offset?, length?)`

Host binding errors (`ArmoryError`) propagate cleanly into guest `try/catch` blocks; non-`ArmoryError` internal faults are sanitized.

## Safety Boundary

- Discovery is not execution. Declaring a project never makes it runnable.
- Active target-bearing capabilities require a signed, single-use, DNS-bound, short-lived authorization receipt (`armory_engage`, 1–30 minutes, validated per `target_kind`) AND externally enforced egress containment.
- Persistent tunnels, C2 controllers, and autonomous agents are never automatically started.
- WebSocket binds strictly to loopback (`127.0.0.1`, `::1`, or `localhost`), rejects unauthorized or disallowed/duplicate `Origin`/`Authorization` headers before HTTP 101 upgrade, closes binary frames (`1003`) and `>1 MB` UTF-8 frames (`1009`), and enforces TLS certificate/key pairing (`>= TLS 1.2`) whenever TLS flags are passed.
