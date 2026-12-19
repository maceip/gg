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

1. **Stage corpus** from sibling checkouts pinned by `../arsenal.lock.json`
   using `release/corpus-recipe.json`:

   ```bash
   armory corpus --source /path/to/GG --destination release/_staged/corpus \
     --snapshot-id "$(date -u +%Y%m%d)-armory" --lock /path/to/GG/arsenal.lock.json
   ```

   This emits `corpus-manifest.json`, `corpus.tar.gz`, and `sha256` entries for
   every selected file. It never copies `.git`, `.data`, scratch trees, or the
   optional AGPL signatures pack.

2. **Stage locked dependencies** for the target interpreter/ABI (a lock file
   with exact versions and hashes) and a CPython runtime matching the
   platform. Do not freeze `.venv`, `.data`, or arbitrary checkout content.

3. **Build the native executable** with the selected freezer (PyInstaller
   onefile is the initial candidate; Nuitka is the fallback):

   ```bash
   python release/build.py --target macos-arm64 --corpus release/_staged/corpus --out dist/
   python release/build.py --target windows-x64 --corpus release/_staged/corpus --out dist/
   ```

   Required hidden/private imports include `mcp.server.stdio`,
   `armory.quickjs_worker`, `armory.adapter_worker`, `armory.adapter_factory`,
   QuickJS, Pydantic Core, RPDS, cryptography, SQLite, and the embedded corpus.
   The corpus manifest and archive are added as release resources and found
   through `sys._MEIPASS/corpus` at runtime.

4. **Sign and notarize** the final executable:
   - Windows: Authenticode sign with a trusted timestamp (`release/sign.py`
     accepts a signing command or Azure Trusted Signing-compatible hook).
   - macOS: `codesign --options runtime --timestamp` with Developer ID, then
     `xcrun notarytool submit --wait`, then `xcrun stapler staple`.

5. **Emit release record**: SHA-256 of final executables, SBOM
   (`cyclonedx` or equivalent from the locked environment), source/corpus
   revision, dependency lock digest, notices (`THIRD-PARTY-NOTICES.md`), and
   `docs/PACKAGING.md`.

## Runtime behavior

- No installer service, scheduled task, launch agent, listener, updater, or
  auto-start item is created.
- The first data request materializes the embedded corpus into the per-user
  cache; `initialize` and `tools/list` do not write.
- Session state is ephemeral (temp directory, removed on clean exit) by
  default. Pass `--retain-state` to use the per-user state root.
- No network is opened unless an operator explicitly enables a future
  reviewed network executor; `nuclei.web_scan` remains gated.

## Endpoint-security posture

Native signing, notarization, stable digests, and transparent behavior are the
release controls. There is no CrowdStrike-specific evasion, exclusion,
unhooking, AMSI/ETW tampering, injection, obfuscation, or UPX. If a sensor flags
a signed artifact, submit a false-positive report or fix behavior in code.
