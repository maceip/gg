# Native release composition for Armory

This directory defines the deterministic inputs and entry points for the
one-executable-per-platform Armory release. No release artifact is committed
to git; only the recipe, metadata, and build/sign scripts live here.

## Target matrix

- Windows 11 x64: `armory-mcp.exe`
- macOS 15+ arm64: `armory-mcp`

Build on each target platform from a clean, locked input set. No cross-OS
single binary is claimed because QuickJS and the Python native stacks are
platform-specific. Intel macOS is a separate future artifact.

## Pipeline

1. **Stage corpus inputs** from the pinned checkouts. In CI, where no sibling
   checkouts exist, reconstruct the needed paths from `../arsenal.lock.json`
   (every fetch is pinned to the 40-character commit and verified):

   ```bash
   python armory/release/stage_corpus.py --lock arsenal.lock.json \
     --destination .ci-staged/corpus-src
   ```

   Locally, the sibling checkouts can be used directly as `--source`.

2. **Build the corpus snapshot** from the staged source:

   ```bash
   armory corpus --source .ci-staged/corpus-src --destination .ci-staged/corpus \
     --snapshot-id "$(date -u +%Y%m%d)-armory" --lock arsenal.lock.json
   ```

   This emits `corpus-manifest.json`, `corpus.tar.gz`, and `sha256` entries for
   every selected file. It fails closed if the source is empty or missing any
   required file. It never copies `.git`, `.data`, scratch trees, or the
   optional AGPL signatures pack.

3. **Build the native executable** with PyInstaller. Default is onefile; pass
   `--mode onedir` for the faster-launch unpacked directory (measured: ~0.3 s
   launch vs ~2.1 s; see `docs/ARCHITECTURE-RESEARCH.md`):

   ```bash
   python release/build.py --target macos-arm64 --corpus .ci-staged/corpus --out dist/
   python release/build.py --target windows-x64 --corpus .ci-staged/corpus --out dist/
   # faster startup, directory artifact:
   python release/build.py --target macos-arm64 --corpus .ci-staged/corpus --out dist/ --mode onedir
   ```

   The launcher is `release/entry.py` (absolute import; PyInstaller executes
   it as a top-level script). Hidden imports cover the private worker roles and
   the MCP server modules; `armory`, `armory.adapters`, `websockets`,
   `pydantic`, `pydantic-core`, `jsonschema`, and `rpds` are collected as
   submodules. The corpus manifest and archive are added as release resources
   and found through `sys._MEIPASS/corpus` at runtime.

4. **Smoke-test the artifact** from a cold directory with a fresh HOME:

   ```bash
   python release/smoke.py dist/armory-mcp
   ```

   This runs `--help`, `manifest`, and `catalog`; performs an MCP stdio
   handshake, `tools/list`, and one data-backed capability call against the
   embedded corpus; and asserts no listener, no writes under HOME during
   `initialize`/`tools/list`, and a clean exit on stdin close.

5. **Sign and notarize** when credentials are available:

   ```bash
   # macOS
   python release/sign.py dist/armory-mcp \
     --macos-identity "Developer ID Application: ..." --notary-profile armory-notary
   # Windows
   python release/sign.py dist/armory-mcp.exe --signtool-arg /sha1 --signtool-arg <SHA1>
   # verify an existing signature only
   python release/sign.py dist/armory-mcp --verify-only
   ```

   Without credentials `sign.py` returns rc=2 and leaves the artifact unsigned.

6. **Compose release metadata**:

   ```bash
   python release/compose.py dist/armory-mcp --corpus .ci-staged/corpus \
     --out release-out --platform macos --architecture arm64 --minimum-os 15 \
     [--signed --signing-detail "..."]
   ```

   Emits `SHA256SUMS`, `sbom.cdx.json` (CycloneDX 1.5 inventory of the
   bundled Python packages), and `release-record.json` from
   `release-record.template.json`.

The CI workflow `.github/workflows/armory-release.yml` runs all of this on
`macos-14` and `windows-latest`, signing only when the certificate secrets are
configured, and uploads the composed release directory per target.

Measured on macOS arm64 (Python 3.14, PyInstaller 6.22.3): the macOS artifact
is ~23 MB. Broker launch + `initialize` is ~2.1 s with a warm disk cache and
~2.0-2.2 s cold: ~1.8 s is the one-file bootstrapper extracting the bundle on
every process start (an empty frozen binary takes ~0.5 s; a warm `--help` takes
~1.8 s), and ~0.2 s is Armory init. Warm per-call path: the first
`armory_capability_call` pays ~1.9 s for its private adapter worker (same
binary, same extraction) and subsequent calls on that lane take ~0.01 s.
`armory_code_execute` reuses one QuickJS worker per lane: the first call pays
the ~2.3 s spawn, subsequent calls take ~1-2 ms (a fresh QuickJS context per
call keeps guest state isolated). Timeouts retire and respawn the worker.

Acceptance: broker launch <= 3 s is accepted for the async scan use case;
the warm per-call path is the latency that matters. A sub-1.5 s broker launch
would need a persistent runtime (Nuitka or a Go/Rust rewrite).

## Runtime behavior

- No installer service, scheduled task, launch agent, listener, updater, or
  auto-start item is created.
- The frozen executable defaults to the packaged (`jetski`) profile, so
  `armory-mcp stdio` works with no flags. The corpus is embedded.
- The first data request materializes the embedded corpus into the per-user
  cache; `initialize` and `tools/list` do not write.
- Session state is ephemeral (temp directory, removed on clean exit) by
  default. Pass `--retain-state` to use the per-user state root.
- No network is opened unless an operator explicitly enables a future
  reviewed network executor; `nuclei.web_scan` remains gated.
- The MCP stdio transport uses duplicated stdin/stdout descriptors so its
  teardown does not close the interpreter's stdout (which would otherwise make
  the PyInstaller bootloader fail its final flush on exit).

## Endpoint-security posture

Native signing, notarization, stable digests, and transparent behavior are the
release controls. There is no CrowdStrike-specific evasion, exclusion,
unhooking, AMSI/ETW tampering, injection, obfuscation, or UPX. If a sensor flags
a signed artifact, submit a false-positive report or fix behavior in code.
