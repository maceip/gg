# Orchestrator

Go multi-agent and swarm orchestration runtime (`module github.com/maceip/gg/orchestrator`).

## Build & Test

```bash
go vet ./...
go test -race ./...
go build -o jetskictl ./cmd/jetskictl
```

## Standing fleet — members as always-on services

`scripts/fleet_launchd.sh` installs `jetskictl member` as a launchd
LaunchAgent, so a machine is always-swarm-capable with no manual
bring-up. The service adopts its identity from the 0600 state file
across restarts and reboots, parks idle on the one held `events` call
(50 s), and SIGTERM — `bootout`, reboot — drains an in-flight run back
to the pool: the member already treats SIGTERM exactly like Ctrl-C.

```bash
# first install on a machine: mint a 1-use invite on the lead …
./jetskictl call InviteMember '{"name":"mbp-worker"}'
# … then on the worker machine (all config via env, forwarded into the service):
FLEET_WORKSPACE="$PWD" FLEET_INVITE=<code> \
JETSKI_GATEWAY_URL=http://127.0.0.1:18101 JETSKI_MODEL=anthropic:claude-demo \
    sh scripts/fleet_launchd.sh install ./dist/jetskictl
sh scripts/fleet_launchd.sh status      # launchd state + last log lines
sh scripts/fleet_launchd.sh uninstall   # identity kept; --purge deletes it
```

Fleet semantics under launchd: `KeepAlive {SuccessfulExit: false}`
restarts a crash, OOM kill or transport failure (exit 1) after 30 s. A
lead-side kill (exit 3 — grants stripped server-side, "you were killed
and cannot add workers") makes the identity impotent, so launchd's
retries are log noise, not danger; `uninstall` stops them, and
returning to the swarm takes a fresh invite (invites are 1-use by
design). The invite rides the plist's env as `JETSKI_BOARD_INVITE`
(the plist is chmod 600); after the first run joins, reinstall without
`FLEET_INVITE` to scrub the consumed code. State, trajectory data and
logs live under `~/.jetskictl/fleet/<name>/` — outside the workspace,
which stays clean.
