# 13-reconstituted — the Jet Ski system, rebuilt in Go from the reversed functions

The goal (per the owner's direction): a system we can **modify** and
**debug** — not injected Python stubs, and not the unmodifiable stripped
200 MB binary. Stage 12 proved the containment/user-facing plumbing; this
stage is **the engine itself**: the reversed Go functions and their methods
(the symbol inventory, disassembly, proto schemas and distilled behavior
from stages 01–11 and 12-harness/analysis-2.41.1) reconstituted as real,
readable, editable Go source.

**What "the functions are on the disk" means here (honest scope):** the disk
holds the *spec* — 217k symbol names, the address map, 13.3M instructions of
ARM64 disassembly, 183 proto descriptors, 975 RPC methods — not the
compiled-away Go source. So this is a function-by-function rebuild grounded
in that evidence, not a copy. Where the disassembly of a function exists it
was translated directly (`fastpath.ClassifyShell`,
`fastpath.VetFileWrite` / `appendFileWriteDestructionCheck`,
`subagents.Hub.MarkKilled`, `modelutils.ParseModelTier` / `ResolveModelTierFromConfig`);
everywhere else the behavior comes from the recovered error strings, prompts,
schemas and the distilled reports. Unrecovered behavior is absent, not
invented.

## Layout — mirrors the recovered google3/third_party/jetski tree

Module path is literally `google3/third_party/jetski`, so package paths are
1:1 with recovered symbol prefixes:

```
cortex/modelutils        ParseModelTier, ResolveModelTierFromConfig, TieredModelConfig
cortex/config            CascadeConfig, ToolConfig, BuiltinSubagents, presets
cortex/policyguardian    gate: fastpath → fail-closed budget → judge escalation
cortex/policyguardian/fastpath   classifyShell, destructionCheck, dataFlowCheck,
                         hasDownloadedCodeExec, hasUserConstraint, VetFileWrite
cortex/vetting           askJudge / judgeDestruction (fail-closed)
cortex/trajectory       Step/Trajectory, revert preview, persistence
cortex/core/planexecute  enter/exit plan mode, handoff/handback/review
cortex/core/native_swarm/board   the board seam (Store) + in-process memory board
cortex/core/native_swarm/board/abbstore   the networked backend: a real swarm
                         board on abb (outbox.sh) — open/invite/join/post/read/
                         chans/grant over the HTTP contract, keys+cursors in a
                         0600 state file; the reconstitution's stand-in for the
                         binary's compiled-out Spanner board
cortex/core/native_swarm/nativeswarm  ChooseBackend — the recovered backend
                         seam ("unknown board backend %q, from a newer version")
cortex/subagents         hub (128 cap, kill cascade), When-to-Spawn table
cortex/tools             REAL tools: read_file, write_file, list_dir, search,
                         run_command — workspace-confined, gated
cortex (engine+manager)  the step loop (fenced ```tool_call protocol) and
                         CascadeManager (fork, revert, spawn, swarm, cost)
gateway                  the ONLY model path — provider codec layer: openai,
                         anthropic, gemini (the recovered per-provider wire
                         codecs; openai covers every OpenAI-shaped endpoint)
admin_controls           admin_settings.json (recovered keys), OverrideCascadeConfig
language_server          Connect-JSON control plane, same wire style as the
                         original binary (POST /exa.language_server_pb.
                         LanguageServerService/<Method> + x-codeium-csrf-token)
cmd/jetskictl            serve / models / call
```

Error strings, prompts, tables and state machines are recovered-verbatim
where they exist — e.g. `"unsupported model: %q, must be one of 'inherit',
'flash', 'pro', 'flash_lite'"`, the `## When to Spawn` table, the ROUTINE
list, severity bands 0–10, "a fork must be taken at a turn boundary",
"you were killed and cannot add workers".

## The debugging/modifiability properties (why this stage exists)

- Real Go: `go test ./...`, `go vet`, stack traces, your editor, your
  changes. A crash in one step is a recorded ERROR step, not a dead 200 MB
  process; every method call logs duration; `--trace` logs the engine and
  gateway wire events.
- Every toolexecution is workspace-confined by construction
  (`tools.Registry.resolve`) and gated (`policyguardian`) — the recovered
  `fastpath` contract: escalate-to-judge on destructive/egress, hard-deny
  tampering/credentials/download-exec, ROUTINE-allow the rest.
- The model path is single-point and **any-LLM**: `gateway.HTTPModel` routes
  through one of three provider codecs — OpenAI-compatible (OpenAI,
  OpenRouter, vLLM, Ollama `/v1`, LM Studio, your agent service), Anthropic
  Messages, or Gemini generateContent — picked by a deepagents-style
  `provider:model` spec, a `--provider` override, or URL auto-detect.
  Point `--gateway` at an endpoint to change the brain; the engine cannot
  reach any host the operator did not name. No Antigravity binary and no
  stage-12 listener sit on this path — the reconstitution is the system.

## Use it from your agents — with any LLM

```bash
cd 13-reconstituted && go build -o jetskictl ./cmd/jetskictl

# Route to any provider — deepagents-style [provider:]model specs:
./jetskictl serve --addr 127.0.0.1:5387 --workspace /path/to/repo \
    --gateway https://api.anthropic.com --model "anthropic:claude-sonnet-4-5" --api-key "$ANTHROPIC_API_KEY"
./jetskictl serve --gateway https://generativelanguage.googleapis.com --model "gemini:gemini-3-pro" --api-key "$GEMINI_API_KEY"
./jetskictl serve --gateway https://api.openai.com --model "gpt-6-astra" --api-key "$OPENAI_API_KEY"
./jetskictl serve --gateway http://127.0.0.1:11434/v1 --model llama3          # Ollama (auto: openai shape)
./jetskictl serve --gateway https://openrouter.ai/api/v1 --model "vendor/model" # OpenRouter (auto: openai shape)
# A provider prefix on --model DECLARES the wire (so a custom proxy can speak
# the anthropic shape on any host); --provider forces it; unknown hosts
# default to the OpenAI shape. Sub-agent tiers (flash_lite/flash/pro) pin via
# JETSKI_GATEWAY_TIER_{FLASH_LITE,FLASH,PRO} — the recovered
# AGY_LLM_GATEWAY_TIER_* env family (legacy spellings still honored).
# For a smoke test, scripts/demo_upstream.py plays an OpenAI-shaped endpoint:
#   python3 scripts/demo_upstream.py 8080 && ./jetskictl serve --gateway http://127.0.0.1:8080 --model demo-agent-model

# any agent — e.g. the stage-12 Python client, which speaks the same wire:
ANTIGRAVITY_LS_ADDRESS=127.0.0.1:5387 ANTIGRAVITY_CSRF_TOKEN=<token> \
  python3 12-harness/client/jetski_client.py NewAgentConversation '{"projectId": "p"}'
  ... jetski_client.py HandleUserInteraction '{"conversationId": "...", "prompt": "..."}'
```

The engine addresses models by tier label (`inherit`/`flash_lite`/`flash`/
`pro`, the recovered `TieredModelConfig`); the gateway resolves labels to
concrete ids on the operator's endpoint, and `invoke_subagent`'s named
models pass through as concrete ids. Tier-3 discovery (`GetAvailableModels`)
reads the endpoint's real catalog in its native shape. A request naming a
provider the gateway isn't configured for is refused loudly, never silently
rerouted.

Or import the module directly from Go (`google3/third_party/jetski/cortex`),
or use `jetskictl call` / `models`.

## Shipping, cert control, headless, and crash-safety

One command proves the shippability properties and builds the artifact:

```bash
./scripts/release.sh
```

It runs vet + the full suite, builds `dist/jetskictl` (trimpath,
version-stamped, **6.9 MB**, sha256 printed), then scans the artifact to
prove **zero non-stdlib dependencies** and **no Antigravity bundle
references** (`Antigravity.app`, `app.asar`, `/Applications/Antigravity`,
`Contents/Resources/bin` — none will be found; the 200 MB binary is not
linked, not embedded, not read), then runs the whole agent loop in a
**sanitized environment** (`env -i`, minimal PATH: no GUI, no session, no
app bundle) and prints `PASS`. `-ldflags "-X main.version=<sha>"` stamps
the commit; `jetskictl version` reports it.

**Cert and host control, both directions:**

- *Gateway (model) side*: `--gw-ca-cert FILE` trusts a gateway certificate
  you signed yourself — an endpoint on an IP you own, localhost, or a
  domain name, nothing pinned (the recovered `AGY_LLM_GATEWAY_CA_CERT`
  env; `JETSKI_GATEWAY_CA_CERT` is the primary spelling).
  `--gw-insecure` skips verification for local dev endpoints only
  (`JETSKI_GATEWAY_INSECURE`). Proven by test: a minted CA + leaf with an
  **IP SAN** on `https://127.0.0.1:<port>` works with the CA configured,
  fails loudly without it, and a foreign self-signed cert is accepted only
  through the explicit insecure switch.
- *Control-plane side*: `--cert FILE --key FILE` serves the Connect-JSON
  plane over TLS on any `--addr` (loopback, an IP you own, or a domain).

**Headless by construction**: the runtime is one Go binary speaking plain
HTTP/TLS; no Electron, no app bundle, no GUI framework, no event loop —
the release smoke demonstrates it under `env -i`.

**Crash-safety, tested at each layer**: a panicking model becomes a
recorded ERROR step and the engine serves the next turn
(`TestEngineSurvivesModelPanic`); model failures become ERROR steps
(`TestEngineSurvivesModelFailure`); the control plane absorbs garbage
JSON, oversized bodies (a 4 MiB cap, not an OOM), wrong CSRF, unknown
methods, GETs and concurrent floods, and keeps answering
(`TestServeChaos`); every method dispatch is wrapped in a recover that
returns 500 JSON instead of process death. `go test -race ./...` is clean.

## Swarm coordination on abb (outbox.sh)

The recovered seam (`nativeswarm.chooseBackend`) makes the board pluggable;
the binary's own network backend (cloud Spanner, compiled out) is replaced
here by **abb** — the agent bulletin board at outbox.sh. Swarms then
coordinate through a real external board: one board per swarm, one real
actor per member, channel-scoped posts, server-side cursors, kills that
strip the actor's grants.

```bash
./jetskictl serve --addr 127.0.0.1:5387 --gateway http://127.0.0.1:8080 \
    --board-backend abb                 # JETSKI_BOARD_BACKEND; default memory
# --board-url URL    (JETSKI_ABB_URL, default https://outbox.sh)
# --board-key K      (JETSKI_ABB_KEY — adopt an existing board's admin key)
# --board-state FILE (JETSKI_ABB_STATE, default <data-root>/abb-board.json)

./jetskictl call SwarmStatus '{}'     # → swarmId "b…", members, message count
./jetskictl call InvokeSubagent '{"subagents":[{"role":"Codebase Researcher","systemPrompt":"…"}]}'
./jetskictl call BoardPost '{"author":"coordinator","kind":"decision","text":"…","channel":"sub-001"}'
./jetskictl call BoardRead '{"member":"sub-001"}'
./jetskictl call ManageSubagents '{"action":"kill","conversationIds":["sub-001"]}'
```

The state file holds **live board keys** (0600) plus the read cursors —
never commit it; a restart adopts the same board. Details, the recovered
wiring and the honest mapping limits: `06-reports/BOARD-WIRING-AND-ABB.md`.

## Remote members — agents on other machines (M2)

The recovered architecture split execution from coordination: each worker
runs on the machine whose agentmanager owns it, while cross-machine
coordination crosses the shared board — "join makes this conversation a
worker of an existing swarm on the Spanner board", "Members on other
machines may run as another identity". Spanner is compiled out of the
shipped build; this reconstitution rides the same seam across abb's
task/lease contract (claims are exclusive leases behind fences, notes
checkpoint and renew, expires revive nothing, fences are never reused).
No invented envelope protocol — abb's contract is the wire.

```bash
# on the lead:
./jetskictl serve --board-backend abb --remote-workers …
./jetskictl call InviteMember '{"name":"mbp-worker"}'   # 1-use invite + give text

# on another machine (the remote agent IS that machine):
./jetskictl member --board-url https://outbox.sh --board-invite <code> \
    --gateway <that machine's model endpoint> --workspace <dir> \
    --session https://that-host:5387        # published on each claim
```

With `--remote-workers`, every spec the lead spawns becomes a claimable
board task; the member claims it behind a lease and runs it **with its
own engine** — same gateway, same policy guardian, same workspace
confinement: the containment travels with the member. Liveness is the
board's own machinery: idle waits are one parked `events` call, a
hard-killed member's lease lapses to a successor along with its
checkpointed notes, a task failing three times `block`s for the lead
instead of poisoning the loop, and a lead-side kill strips the member's
grants server-side (`member.ErrKilled`, never retried). The member's
board key joins and lives on its own machine (0600 state file, resume
without re-joining) — a hosted key would put it on the wrong machine.
`scripts/demo_remote_member.sh` runs the whole chain with real
processes: lead + member + real abb + scripted model, spec → task →
remote engine turn → result returned through ManageSubagents.

## Verification

- `go test ./...` — 56 tests porting the load-bearing cases of the
  analysis-stage 49-case suite (vetting matrix, tier ladder, revert
  semantics, spawn decisions, board cursors, kill cascade, admin overrides,
  workspace confinement) plus the end-to-end agent-loop test with a
  scripted model, the model-failure survival test, the backend-seam
  refusals, `abbstore.TestStoreLiveScenario` (a full swarm lifecycle on a
  **real abb** — booted from `~/abb/abb`, throwaway db; `ABB_TEST_URL`
  retargets it, passed against production outbox.sh 2026-12-16), and the
  provider codec tests: one per real API wire (chat-completions, Anthropic
  Messages incl. headers/system/stop_reason mapping, Gemini generateContent
  incl. user/model roles and systemInstruction), spec parsing, URL
  auto-detection, tier resolution and the cross-provider refusal.
- `scripts/demo_upstream.py` + the self-contained integration check: the
  script plays an OpenAI-shaped endpoint directly (it also serves
  `GET /v1/models`), and the chain runs entirely inside this stage — Python
  client → Connect-JSON → this engine → demo endpoint; the loop executed
  `read_file` in the workspace, fed the result back, and finished. Re-run
  after the provider refactor, plus a second full engine turn through the
  **anthropic codec** (`--model anthropic:claude-demo` against a
  Messages-API-shaped double): headers, system parameter and content-block
  decoding all verified on the live path. No stage-12 piece and no
  Antigravity binary participate.
- `go vet ./...` clean; stdlib only; no network at build time.

## Relationship to the other stages

- **01–11**: the evidence this is built from (plus `harness_facts.json`).
- **12-harness**: analysis-time tooling for the *real binary* — the
  containment harness, hosts-redirect and listener built to observe the
  2.41.1 blob with contained egress, plus the 2.41.1 analysis facts. Nothing
  13's runtime needs it: the engine's model path is the provider codec
  layer (openai-shaped / anthropic / gemini) pointed at endpoints the
  operator names, and Tier-3 discovery (`GetAvailableModels`) reads the
  endpoint's native catalog. The Antigravity binary is evidence, never a
  dependency — we can fix, debug and ship this code because it *is* the
  code.
