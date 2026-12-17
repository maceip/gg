# Antigravity Swarm Spanner Schema: Final Research Closeout

**Status: CLOSED. The physical Spanner schema could not be found.** · 17 Dec 2026

## Conclusion

We could not recover the Cloud Spanner schema behind Antigravity's swarm board, despite an extensive effort. It is not on this machine, in the remote devbox, or in any of our reverse-engineering archives. The schema most likely exists only inside Google: the builds we have contain no working Spanner code, and every swarm we observed stored its data locally.

**For Enterprise IT:** In every build and environment we tested, swarm coordination data is stored as plain JSON/JSONL files on the machine running the agent. No swarm data was observed in Spanner or any other cloud database. Any server-side schema is Google-internal and has to be requested from Google.

## What we tried

| # | Effort | Result |
|---|---|---|
| 1 | Reverse-engineered `language_server` from Antigravity 2.41.1 (macOS arm64, SHA-256 `452444bb…ab20e`). Recovered Go symbols, type metadata and disassembly | Backend choices exist (`auto`, `spanner`, `local`), but the Spanner factory is unset. No Spanner client library (`cloud.google.com/go/spanner`, `google.spanner.v1`, `spanner.googleapis.com`) is in the binary |
| 2 | Searched the binary for registered protobuf types for swarm, board and roster records | None. The only native-swarm proto is `native_swarm/proto/model_descriptions.proto` (model and quota descriptions) |
| 3 | Searched every jet-ski folder: `GG/jet-ski`, `GG/jet-ski-private-archive`, `GG/orchestrator`, `~/autoplan/.planai-queue/jetski_workspace`, `~/.workbuddy-ai/projects/Users-mac-Jet Ski` | No board `.proto`, DDL or Spanner schema. The earlier reconstruction (`13-reconstituted`) already calls Spanner "compiled out" and replaces it with a stand-in |
| 4 | Inventoried every existing swarm on the Mac | 9 of 9 local: 177 members, 806 messages, no Spanner anchor |
| 5 | Passive Mac monitoring during live swarm runs (2–3 s heartbeat) | Captured local activity only. No Spanner traffic or anchors |
| 6 | Ran a live swarm on a remote Antigravity cloud devbox (`JS-REMOTE-02`, Cloud Hypervisor microVM) | `swarm.json` read `"backend": "local"` with no `db` field. The remote swarm tool offers no `backend` or `join` option |
| 7 | Dumped every swarm directory on the remote devbox | 1 swarm, local. Files: `swarm.json`, `members.json`, `board.jsonl` |
| 8 | Recovery experiments on the remote swarm | Idle workers were automatically marked killed when the host unloaded them (2 of 2). `fork` from a killed worker returned "added" but the new worker started with **no** history |

## What we do know (the real storage format)

The location is `<app data>/brain/<conversation-id>/.system_generated/swarm/`. On the Mac that is `~/.gemini/antigravity/brain/...`; on a cloud devbox it is `/home/antigravity/.gemini/jetski/brain/...`.

- **`swarm.json`:** `{version, backend, swarm_id, db?, created_at}`
- **`members.json`:** `{title, members: {name: {conversation_id, role, desired_state, phase, desired_model, applied_model, model, workspace_mode, workspace?, wake_mode, wait_since, last_read_seq, last_nudged_seq, last_park_blocked_seq, killed}}, channels?}`
- **`board.jsonl`:** one message per line, `{seq, agent, text, time, kind?, request_id, channel?, control?}`. Sequence numbers start at 1 with no gaps, and `request_id` is used to de-duplicate.
- **`plan.json`:** optional.

These files are **plaintext**. Agent message text can contain code or secrets. Data residency follows the machine running the agent.

## Best-effort inference (clearly not observed)

[ANTIGRAVITY-SWARM-SPANNER-INFERRED.sql](ANTIGRAVITY-SWARM-SPANNER-INFERRED.sql) is our estimate of what the schema would likely look like: four tables (`Swarms`, `Members`, `Messages`, `Channels`) keyed by `SwarmId`.

- **High confidence:** the columns. They come from recovered Go record types and 10 real swarms.
- **Our assumptions:** table names, keys, indexes and transactions.
- **Status:** do not treat this file as Google's schema.

## Why the schema matters less than it seems

IT's real concerns are where the data lives, what it contains, who can read it and how long it is kept. All four are answered above by the local file format. A Spanner schema would only matter if board data left the machine for Google's cloud, and that was not observed in any environment we tested.

## The only remaining route

Ask Google, through enterprise support or the account team, for the hosted-swarm data model, data residency and retention policy. That requires a build with the Spanner backend enabled and a schema export approved by the database owner. Nothing more can be obtained from the client side.

## Evidence trail

- The Antigravity conversation `dc868338-7576-4dfc-b45d-1187af5c9980` holds these artifacts:
  - `Antigravity-Swarm-Storage-IT-Brief.md`
  - `Jetski-Swarm-Recovery-Prior-Report.md`
  - `inferred_swarm_board_spanner.sql`
- The binary string `backend must be auto, spanner or local, got %q` confirms the backend choices. The flag `enable_conversation_leases` ("cross-host Colossus conversation leases", off by default) covers conversations, not swarm boards.
- The remote and Mac builds differ. The remote runtime's message "Unloaded workers … marked killed" does not exist in the 2.41.1 Mac binary.
