# Packaging, processes, state, and endpoint-security posture

This document describes how a native `armory-mcp` artifact is composed and
what it does on a host. It is intentionally factual and contains no
CrowdStrike-evasion technique.

## Artifact composition

Armory is built as an onedir PyInstaller tree per target platform/architecture
and shipped as one deterministic archive:

- Windows 11 x64: `armory-mcp-windows-x64.zip` (contains `armory-mcp.exe` + `_internal/`)
- macOS 15+ arm64: `armory-mcp-macos-arm64.tar.gz` (contains `armory-mcp` + `_internal/`)

The tree embeds CPython, locked Python and native dependencies (QuickJS,
Pydantic Core, RPDS, cryptography), the Armory control plane, all capability
declarations, private QuickJS/adapter worker roles, the selected offline corpus
archive, manifest, and notices. It requires no system Python, package manager,
sibling checkout, or `.git` directory at runtime. Onedir is the default layout
because it launches in ~0.3 s (vs ~2.1 s for a onefile self-extracting build,
which re-extracts the bundle on every process start). `--mode onefile` remains
available for a single-executable build.

Universal cross-OS binaries are not claimed: native Python extensions require
separate per-platform builds. Intel macOS is a separate later artifact.

The frozen executable defaults to the packaged (`jetski`) profile, so
`armory-mcp stdio` starts the embedded-corpus broker with no flags. The MCP
stdio transport runs on duplicated stdin/stdout descriptors so its teardown does
not close the interpreter's own stdout.

## Process tree

```
jet-ski / native Antigravity McpManager
  └── armory-mcp --profile jetski stdio        (top-level MCP broker)
        ├── armory-mcp --armory-private-quickjs-worker <handshake>   (one reused worker per code lane)
        └── armory-mcp --armory-private-adapter-worker <handshake>   (one reused worker per adapter lane)
```

There are no services, scheduled tasks, launch agents/daemons, startup items,
listeners, beacons, updaters, or background repair tasks. In the jet-ski
profile only stdio is used; the optional authenticated loopback WebSocket is an
explicit developer/operator mode.

## Dormancy

- Armed at rest: no running process until the consumer starts it.
- Idle broker: blocks on stdio; no state directory, SQLite database,
  authorization key, corpus cache, workers, DNS, or sockets are created by
  `initialize` or `tools/list`. The broker exits after the configured idle
  timeout (default 300s for the jet-ski profile) when no request is active.
- Active request: immutable corpus is materialized into a per-user,
  content-addressed cache on first data-backed request; state is created only
  when a stateful operation is invoked.

## Files and state locations

| Purpose | macOS | Windows |
|---|---|---|
| Install | `~/Library/Application Support/Armory/mcp/<version>/<arch>/` | `%LOCALAPPDATA%\Armory\mcp\<version>\<arch>\` |
| Corpus cache | `~/Library/Caches/Armory/corpus/<snapshot>/<platform>/` | `%LOCALAPPDATA%\Armory\Cache\corpus\<snapshot>\<platform>\` |
| Session state/artifacts | `~/Library/Application Support/Armory/state/<workspace>/<partition>/` | `%LOCALAPPDATA%\Armory\state\<workspace>\<partition>\` |

Paths are per-user and private (POSIX modes on macOS; ACLs via `icacls` on
Windows). Freezer-native runtime extraction uses the platform temporary
directory and the selected freezer's documented mechanism.

## Corpus

The snapshot is allowlisted (see `release/corpus-recipe.json`) and
content-addressed (`armory.corpus-snapshot/v1`). Paths are normalized relative
regular files only; symlinks, traversal, duplicates, and oversized archives are
rejected. It excludes `.git`, `.data`, sibling scratch trees, and the optional
AGPL rule pack by default. Source commits come from `arsenal.lock.json`, never
from runtime `.git` probing in packaged mode.

## Network

Default: no network. Offline capabilities read local immutable corpus data.
`armory_engage` resolves a target name and issues an HMAC-signed receipt but
does not contact a target. `nuclei.web_scan` remains gated and refuses; no
scanner, templates, Git, C2, tunnel, or Docker process is launched by the
offline binary.

## Release trust

- Windows executables are Authenticode-signed with a trusted timestamp.
- macOS executables are Developer ID signed with hardened runtime, notarized,
  and stapled.
- Each release publishes SHA-256 digests, SBOM, dependency locks, source and
  corpus revisions, notices, and process/state/network disclosure.
- No UPX, obfuscation, signature mutation, runtime binary download, EDR
  exclusion, unhooking, AMSI/ETW modification, or CrowdStrike-specific bypass.
- No engineering design guarantees non-detection on every host. If a signed
  release is flagged by an endpoint sensor, handle it as a false-positive
  submission or an ordinary behavior/code fix.

Build entry point: `release/build.py` (see `release/README.md`).
