# Armory

Armory is a local, authorization-aware Model Context Protocol (MCP) arsenal control plane inspired by Cloudflare's [Code Mode](https://blog.cloudflare.com/code-mode/). It inventories 35 sibling offensive- and defensive-security repositories with structured Librarian metadata without blindly executing upstream code.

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

All 35 reviewed sibling repositories are inventoried with real `.git/config` upstream URLs, exact on-disk README paths, probed runtime prerequisites (`shutil.which`), MITRE ATT&CK tactics/techniques, NIST SP 800-115 phase, `platform_class`, `review_state`, `execution_mode`, `runtime_status`, and lifecycle `status`:

- `adapter_ready`: Project is on disk and has at least one reviewed, operationally ready capability (`argus-validation-benchmarks`, `ai-agent-attack-signatures`).
- `adapter_gated`: Project has a declared capability whose execution is gated on unprovisioned review or external containment (`nuclei`).
- `controller_required`: C2 controller requiring explicit authenticated operator APIs (`Havoc`, `Mythic`, `PoshC2`, `caldera`, `merlin`, `nukerat`, `sliver`).
- `operator_managed`: Persistent tunnel or redirector requiring explicit listener/route lifecycle (`BounceBack`, `chisel`, `ligolo-ng`).
- `discovered`: Present on disk, cataloged for documentation/research, no callable adapter wired yet.
- `missing`: Cataloged project absent from the current checkout (`Registry(arsenal)` tolerates partial checkouts unless `strict=True`).

Any extra non-excluded sibling directory present on disk is surfaced explicitly with `unclassified=true` and `review_state="unclassified"`.

### Currently Registered Capabilities

| Capability | Project | Risk | Operational Status | Backing Implementation |
|---|---|---|---|---|
| `argus.validate_manifest` | `argus-validation-benchmarks` | `offline` | `ready` (`reviewed`) | Validates JSON against `argus-validation-benchmarks/schemas/benchmark-v2.schema.json` + v2 semantic invariants. |
| `signatures.search_local_log` | `ai-agent-attack-signatures` | `offline` | `ready` (`reviewed`) | Matches local log text against real rules in `ai-agent-attack-signatures/signatures/rules.json` (452 MIT + optional 166 AGPL = 618 rules) and indexes 31 Sigma YAML rules in `sigma/rules/`. |
| `nuclei.web_scan` | `nuclei` | `network` | `gated` (`gated_review`) | Declared with bounded argv builder (`NucleiWeb.command`) and signed target receipts, but execution refuses until a pinned runtime, reviewed templates, and external egress isolation are provisioned. |

## CLI Reference

Read-only catalog commands use `Registry` directly and never create or mutate `armory/.data/`:

```bash
# Search catalog (paginated; defaults to limit=50, offset=0)
.venv/bin/armory catalog --query active_directory --limit 50 --offset 0
.venv/bin/armory catalog --kind controller

# Export full machine-readable 35-project manifest & expansion contract
.venv/bin/armory manifest

# Generate a 0600 bearer token file for the loopback WebSocket transport
.venv/bin/armory init ~/.config/armory/ws.token

# Start MCP over stdio (recommended for local MCP clients)
.venv/bin/armory stdio

# Start MCP over authenticated loopback WebSocket (pre-upgrade HTTP 401/403, Origin check, optional TLS 1.2+)
.venv/bin/armory websocket --host 127.0.0.1 --port 8765 --token-file ~/.config/armory/ws.token --origin http://localhost

# Operator-controlled commit-pinned HTTPS Git acquisition & verification
.venv/bin/armory source add --name example-tool --url https://github.com/org/repo.git --commit <40-hex-sha>
.venv/bin/armory source verify --name example-tool
```

Set `--arsenal /path/to/root` or `ARMORY_ARSENAL=/path/to/root` when running outside the default repository checkout.

## Code Mode QuickJS SDK

`armory_code_execute` compiles guest JavaScript via `new AsyncFunction("armory", source)` inside a fresh, memory- and time-bounded QuickJS child process (`-I -E`, empty `env={}`, isolated process group). Guest code has no filesystem, environment, network, process, or internal IPC primitives—only frozen `armory.*` bindings:

- `armory.catalog.search(query?, kind?, limit?, offset?)`
- `armory.catalog.get(project)`
- `armory.catalog.manifest()`
- `armory.docs.get(project, offset?, length?)`
- `armory.capabilities.call(capability, args)`
- `armory.jobs.get(jobId)`
- `armory.artifacts.read(jobId, name?, offset?, length?)`

Host binding errors (`ArmoryError`) propagate cleanly into guest `try/catch` blocks; non-`ArmoryError` internal faults are sanitized.

## Safety Boundary

- Discovery is not execution. Declaring a project never makes it runnable.
- Active target-bearing capabilities require a signed, single-use, DNS-bound, short-lived authorization receipt (`armory_engage`, 1–30 minutes) AND externally enforced egress containment.
- Persistent tunnels, C2 controllers, and autonomous agents are never automatically started.
- WebSocket binds strictly to loopback (`127.0.0.1`, `::1`, or `localhost`), rejects unauthorized or disallowed/duplicate `Origin`/`Authorization` headers before HTTP 101 upgrade, closes binary frames (`1003`) and `>1 MB` UTF-8 frames (`1009`), and enforces TLS certificate/key pairing (`>= TLS 1.2`) whenever TLS flags are passed.
