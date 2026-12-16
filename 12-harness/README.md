# 12-harness — the reconstituted Jetski system

> **Status (2026-12-16): analysis-time tooling only.** This stage exists to
> observe and contain the *real binary* — the containment rules, TLS
> listener and capture log are for driving the 2.41.1 blob with contained
> egress. **The living system is `13-reconstituted`**: the engine rebuilt in
> Go from the reversed functions, which needs no Antigravity binary and no
> listener — its gateway speaks plain HTTP to your own OpenAI-compatible
> endpoint. Nothing in this stage is on 13's runtime path.

The reverse-engineering stages (01–11) established what the Antigravity
`language_server` ("Jetski") is. This stage **reconstitutes it as a usable
system**: the real binary runs with its own Go engine (no Python stubs, no
injected models), every remote call it makes is **contained and redirected to
a local listener we own**, and our own agents both **drive** it (via its
local control plane) and **serve** it (as the model backend).

Target: the binary actually installed —
`/Applications/Antigravity.app/Contents/Resources/bin/language_server`,
**2.41.1** (216,971,168 B, Dec 2025) — refreshed analysis in
`analysis-2.41.1/`. The 2.32.1 reports in `06-reports/` remain valid
architecture references; version-specific facts were re-derived.

```
                        OUR AGENTS
       drive (Connect-JSON client)      serve (OpenAI-compatible upstream)
            │                                        ▲
            ▼                                        │
   language_server (2.41.1, real engine)             │
   localhost:5387  x-codeium-csrf-token              │
            │  every egress:                         │
            │  model calls ── gateway env ───────────┘
            │                 AGY_LLM_GATEWAY_URL=https://127.0.0.1:8443
            ▼
   jetski-listener (:8443 TLS, SNI per host)
     ├── /v1/chat/completions /v1/messages :generateContent → upstream (recorded)
     ├── /v1/models, /v1beta/models → pinned catalog (models.list / Tier-3 discovery)
     └── everything else (Record*, ListAgents, /log, oauth…) → sink + capture log
            ▲
   /etc/hosts marked block → 127.0.0.1   (defense in depth,
                                        containment/install_containment.sh)
```

## Components

| Path | What |
|---|---|
| `listener/` (Go, stdlib-only) | the local listener: SNI TLS, self-generated CA, model-endpoint proxying, catalog discovery, gRPC/JSON sinks, JSONL capture. No network needed to build (`go build -o jetski-listener .`). |
| `containment/` | marked `/etc/hosts` block (installs/removes byte-identically), curated host list, `admin_settings.example.json` (secondary config path) |
| `client/jetski_client.py` (stdlib) | Connect-JSON driver for the control plane: `call(method, payload)` + wrappers + CLI |
| `tests/` | 14 end-to-end tests: catalog, all three wire shapes proxied (stream + unary), sinks (gRPC trailers, Connect JSON, clearcut), SNI leaves, capture log, 503-without-upstream, client/CSRF |
| `analysis-2.41.1/` | fresh extraction (217,223 symbols, 183 protos) + `harness_facts.json` — every config knob used above, with verbatim evidence strings |

## Bring-up order (containment first, always)

```bash
cd 12-harness

# 1. listener + local CA
cd listener && go build -o jetski-listener . && cd ..
#    your agent/model service becomes the upstream ("serve" half):
./listener/jetski-listener -addr :8443 \
    -upstream  http://127.0.0.1:9000 \
    -upstream-key "$MY_AGENT_KEY" \
    -models "my-model-flash,my-model-pro" &

# 2. hard containment (sudo for /etc/hosts; --trust-ca only for deep TLS interception)
containment/install_containment.sh            # add --trust-ca to also install the CA

# 3. point the binary's model egress at the listener (the binary's own knobs)
export AGY_LLM_GATEWAY_URL=https://127.0.0.1:8443
export AGY_LLM_GATEWAY_CA_CERT=$(pwd)/listener/certs/ca.pem
export AGY_LLM_GATEWAY_MODELS="my-model-flash,my-model-pro"
export AGY_LLM_GATEWAY_TIER_FLASH_LITE=my-model-flash
export AGY_LLM_GATEWAY_TIER_FLASH=my-model-flash
export AGY_LLM_GATEWAY_TIER_PRO=my-model-pro

# 4. launch a contained language_server instance (own address + token)
export ANTIGRAVITY_LS_ADDRESS=127.0.0.1:5387
export ANTIGRAVITY_CSRF_TOKEN="$(openssl rand -hex 16)"
ANTIGRAVITY_EXECUTABLE_DATA_DIR=$(mktemp -d) \
  /Applications/Antigravity.app/Contents/Resources/bin/language_server &

# 5. drive it from your agent ("drive" half)
client/jetski_client.py --healthz
client/jetski_client.py GetServerConfiguration '{}'
client/jetski_client.py HandleCascadeUserInteraction '{...}'
```

Tear down: `containment/remove_containment.sh` (restores `/etc/hosts`
byte-identically) and delete the instance's `ANTIGRAVITY_EXECUTABLE_DATA_DIR`.

## How our agents use it

1. **Drive** — `JetskiClient` (stdlib Python) speaks the binary's own local
   API. Proven inside the binary: its rodata ships a curl example against
   `http://localhost:5387/exa.language_server_pb.LanguageServerService/<Method>`
   with `x-codeium-csrf-token`. 416 method names recovered for 2.41.1
   (`client/jetski_client.py --methods`); conversation-shaped ones include
   `HandleCascadeUserInteraction`, `GetCascadeTrajectory`, `ForkConversation`,
   `WaitForConversationFullyIdle`.
2. **Serve** — the listener forwards all model traffic (OpenAI chat
   completions `/v1/responses`, Anthropic `/v1/messages`, Gemini
   `:generateContent`, Vertex paths) to `-upstream`, re-binding auth to
   your key. Your agent endpoint gets the real Cascade prompt stream — with
   the guarantee that it is the *only* thing the binary can reach.

## Evidence → knob map (from 2.41.1 rodata, `analysis-2.41.1/harness_facts.json`)

| Knob | Evidence (verbatim) |
|---|---|
| `AGY_LLM_GATEWAY_URL/CA_CERT/CLIENT_CERT/CLIENT_KEY/API_KEY/HEADERS/WIRE_PROTOCOL/MODELS/EXTRA_MODELS/TIER_{FLASH_LITE,FLASH,PRO}/PROXY_URL` | env-family strings in rodata |
| `AGY_CA_CERT` | `Configure AGY_CA_CERT or HTTPS_PROXY for corporate proxy and TLS certificate setup.` |
| gateway JSON keys | Go struct tags: `enabled`,`baseUrl`,`customHeaders`,`routeWebFetch`,`caCertPath`,`clientCertPath`,`clientKeyPath`,`wireProtocol` |
| wire protocol validation | `gateway wireProtocol %q is unsupported; must be %q or %q` (+ `isOpenAIGateway`, `GatewayWireProtocol`) |
| catalog ladder | `[ModelConfig] Resolving models from Tier 3 (Gateway discovery at %s, wireProtocol: %s)` / `Tier 4 (Built-in default catalog fallback)` |
| model pinning | `models.list[%d] has an empty modelId`, `no model ID found in TieredModelConfig for tier %q` |
| admin file | `/etc/antigravity/admin_settings.json`, `AdminControls json:"adminControls"`, `agentControls{outsideWorkspaceFileAccessPolicy,...}` |
| control plane | in-binary curl doc, `x-codeium-csrf-token`, `ANTIGRAVITY_{LS_ADDRESS,CSRF_TOKEN}` |

## Open items — resolve empirically at first bring-up

These are flagged, not hidden (static analysis can't settle argument values):

1. **The two valid `wireProtocol` values.** Set
   `AGY_LLM_GATEWAY_WIRE_PROTOCOL=probe-invalid` once; the binary's own error
   prints the accepted values. The listener serves all three wire shapes, so
   either value works operationally.
2. **`HandleCascadeUserInteraction` payload schema.** Request fields live in
   the proto layer the extraction truncates (`language_server.proto`).
   `JetskiClient.call()` passes JSON through and the server's validation
   errors are the discovery mechanism; also check `ConvertTrajectoryToMarkdown`
   and `GetServerConfiguration` first for orientation.
3. **admin-file gateway placement.** Env family is primary and self-documented;
   `admin_settings.example.json` carries the recovered Go-tag keys for the
   `/etc/antigravity/admin_settings.json` route (needs sudo to install).
4. **hosts wildcards.** `/etc/hosts` can't express `*.cloudworkstations.dev`;
   add instance hostnames from the capture log when they appear.

## Safety properties

- No fabricated completions: an unconfigured upstream returns 503 (tested).
- No system changes without explicit action: `/etc/hosts` only via the marked
  block (round-trips byte-identically — tested); system keychain only with
  `--trust-ca`.
- The listener records every exchange to `capture/*.jsonl` — the audit record
  replaces the telemetry that would have shipped (which now sinks locally).
- Nothing in this harness executes the target binary: bring-up step 4 is run
  by the operator, after containment is up.
