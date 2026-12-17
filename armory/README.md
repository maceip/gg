# Armory

Armory is a local, authorization-aware Model Context Protocol arsenal inspired by Cloudflare's [Code Mode](https://blog.cloudflare.com/code-mode/). It indexes the surrounding offensive-security projects without executing their repositories wholesale.

JavaScript runs in a fresh, resource-limited QuickJS interpreter. Guest code has no filesystem, environment, network, process, or credential APIs—only JSON-speaking host bindings. Agents request filtered catalog entries and documentation, generate bounded typed workflows, and retrieve durable jobs by ID. There is no general-purpose shell escape hatch.

This is an explicit **control-plane foundation**, not a claim that every cloned repository is already operational. `discovered`, `controller_required`, and `operator_managed` are lifecycle classifications, not findings or successful attacks.

## Safety boundary

Every active action requires a typed schema, target-specific short-lived authorization, and enforced egress. Currently, networked Nuclei execution is declared but disabled until a pinned runtime, reviewed templates, and an externally scoped container/VM are provided. Offline jobs never contact targets. Persistent tunnels, C2 controllers, and autonomous agents are never automatically started.

WebSocket is loopback by default and requires a bearer token. Use stdio when client configuration allows it. Armory does not auto-start Docker, listen on public interfaces, resolve-source-and-execute code, update upstream tool repositories, or open ports during ordinary discovery.
