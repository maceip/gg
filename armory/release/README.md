# Native release composition for Armory

This directory defines the deterministic inputs and entry points for the
Armory release. No release artifact is committed to git; only the recipe,
metadata, and build/sign scripts live here.

## Target matrix and shipped layout

- Windows 11 x64: `armory-mcp-windows-x64.zip`
- macOS 15+ arm64: `armory-mcp-macos-arm64.tar.gz`

The shipped artifact is **onedir** (PyInstaller's unpacked directory: the
launcher `armory-mcp`/`armory-mcp.exe` plus `_internal/`), packaged into one
deterministic archive per target. Onedir is the default because onefile
re-extracts the bundle into a temp directory on every process start (~2.1 s
launch vs ~0.3 s for onedir; see `docs/ARCHITECTURE-RESEARCH.md`). Installation
is a static unpack of that archive — no service, launch agent, or autostart
item.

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

3. **Build the native artifact** with PyInstaller. Default is `--mode onedir`
   (the fast-launch unpacked directory); `--mode onefile` remains available for
   a single self-extracting executable:

   ```bash
   python release/build.py --target macos-arm64 --corpus .ci-staged/corpus --out dist/
   python release/build.py --target windows-x64 --corpus .ci-staged/corpus --out dist/
   # include the single distribution archive:
   python release/build.py --target macos-arm64 --corpus .ci-staged/corpus --out dist/ --archive
   ```

   The launcher is `release/entry.py` (absolute import; PyInstaller executes
   it as a top-level script). Hidden imports cover the private worker roles and
   the MCP server modules; `armory`, `armory.adapters`, `websockets`,
   `pydantic`, `pydantic-core`, `jsonschema`, and `rpds` are collected as
   submodules. The corpus manifest and archive are added as release resources
   and found through `sys._MEIPASS/corpus` at runtime.

   The onedir layout is `dist/armory-mcp/armory-mcp` (+ `armory-mcp.exe` on
   Windows) and `dist/armory-mcp/_internal/`.

4. **Package the single distribution archive** (deterministic, preserves
   executable bits and symlinks) and verify it by extracting it again:

   ```bash
   python release/package.py archive dist/armory-mcp --platform macos --arch arm64 --out dist/
   LAUNCHER=$(python release/package.py extract dist/armory-mcp-macos-arm64.tar.gz --out /tmp/extracted)
   python release/smoke.py "$LAUNCHER"
   ```

   macOS ships `.tar.gz`; Windows ships `.zip`.

5. **Smoke-test the artifact** from a cold directory with a fresh HOME:

   ```bash
   python release/smoke.py dist/armory-mcp/armory-mcp
   ```

   This runs `--help`, `manifest`, and `catalog`; performs an MCP stdio
   handshake, `tools/list`, and one data-backed capability call against the
   embedded corpus; and asserts no listener, no writes under HOME during
   `initialize`/`tools/list`, and a clean exit on stdin close.

6. **Sign and notarize** when credentials are available. For the onedir
   directory, every Mach-O binary is signed bottom-up on macOS (hardened
   runtime) and the launcher `.exe` on Windows:

   ```bash
   # macOS
   python release/sign.py dist/armory-mcp \
     --macos-identity "Developer ID Application: ..." --notary-profile armory-notary
   # Windows
   python release/sign.py dist/armory-mcp --signtool-arg /sha1 --signtool-arg <SHA1>
   # verify an existing signature only
   python release/sign.py dist/armory-mcp --verify-only
   ```

   Sign before packaging the archive. Without credentials `sign.py` returns
   rc=2 and leaves the artifact unsigned.

7. **Compose release metadata** for the shipped archive:

   ```bash
   python release/compose.py dist/armory-mcp-macos-arm64.tar.gz --corpus .ci-staged/corpus \
     --out release-out --platform macos --architecture arm64 --minimum-os 15 \
     --layout onedir-archive [--signed --signing-detail "..."]
   ```

   Emits `SHA256SUMS`, `sbom.cdx.json` (CycloneDX 1.5 inventory of the
   bundled Python packages), and `release-record.json` from
   `release-record.template.json`.

The CI workflow `.github/workflows/armory-release.yml` runs all of this on
`macos-14` and `windows-latest`, signing only when the certificate secrets are
configured, and uploads the composed release directory per target.

Measured on macOS arm64 (Python 3.14, PyInstaller 6.22.3): the onedir artifact
is ~41 MB on disk (~23 MB as the compressed archive). Broker launch +
`initialize` is ~0.3 s (vs ~2.1 s for onefile, where the bootstrapper extracts
the bundle on every process start); the first `armory_capability_call` pays
~0.2 s for its private adapter worker and subsequent calls on that lane take
~0.01 s. `armory_code_execute` reuses one QuickJS worker per lane: the first
call pays the one-time worker spawn, subsequent calls take ~1-2 ms (a fresh
QuickJS context per call keeps guest state isolated). Timeouts retire and
respawn the worker. The first stateful request materializes the embedded
corpus once (~0.6 s, then cached). See `docs/ARCHITECTURE-RESEARCH.md`.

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
