# Safe arsenal expansion

Adding a directory does not make it an MCP tool. Every capability requires:

1. **Review**: project kind, exact command/API operation, runtime prerequisites, source commit, authorization scope, side effects, network destinations, credentials, and safe defaults.
2. **Typed schema**: bounded variables, formats, enums where possible and `additionalProperties: false`. No arbitrary subprocess argv from agent code.
3. **Controlled target extraction**: resolve the destination and bind an immutable authorization receipt to the exact action, targets, and expiry. DNS changes invalidate the receipt.
4. **Robot-safe execution**: fixed argv; no shell. No persistent subprocesses in metadata or normal scan classes.
5. **Containment**: an externally enforced egress worker, resource/time/output limits, private scratch, unprivileged user, no Docker socket, and pinned reviewed image/binaries/templates.
6. **Evidence**: true exit code, timing, bounded provenance and artifacts. No synthetic scan evidence or fake credential state.
7. **Verification**: unit tests for the exact command/policy boundary; timeout/cancel tests; real local MCP transport tests. Network scanning requires an explicitly authorized isolated test target, never an arbitrary host.

Controllers are separate explicit integrations using authenticated APIs and least-privilege users. A read-only report is not a foothold. Listener lifecycle, route changes, payload generation, remote execution, and implant tasking require distinct acknowledged permissions.

The acquisition pipeline deliberately does not auto-pull upstream changes, execute package setup.py scripts, or build all repositories. Operators choose a reviewed commit and accept build/runtime manifests separately.

## Architectural map

- `registry.py`: exactly known project inclusion/exclusion and reviewed capability metadata.
- `policy.py`: signed, short-lived, single-use target/action authorization and DNS binding.
- `jobs.py`: dispatcher, policy enforcement, durable ownership, and adapter output.
- `sandbox.py`: ephemerally constructed QuickJS interpreter with JSON-only capabilities.
- `api.py`: official MCP schema and tool handlers; transport-independent validation.
- `websocket_transport.py`: authenticated loopback WebSocket carrying MCP `SessionMessage` framing.
- `acquire.py`: explicit commit-pinned HTTP Git acquisition with verification.
- `adapters/`: narrowly reviewed offline or network operation classes.
