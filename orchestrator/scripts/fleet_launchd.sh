#!/bin/sh
# fleet_launchd.sh — install `jetskictl member` as a standing launchd
# service (a "fleet machine": always-swarm-capable, no manual bring-up).
#
#   install JETSKICTL_PATH   generate + load the LaunchAgent
#   plist    JETSKICTL_PATH  print the plist install WOULD write (dry run)
#   status                   launchd state + last log lines
#   uninstall [--purge]      bootout + remove the agent [--purge drops the
#                            identity too — rejoining then needs a fresh
#                            invite, `jetskictl call InviteMember` on the lead]
#
# Everything else arrives through the environment (forwarded into the
# service). First install on a machine needs exactly one of identity
# bootstraps:
#
#   FLEET_INVITE=<code>           1-use invite — the first run joins and
#                                 persists the key to the state file, then
#                                 REINSTALL WITHOUT IT to scrub the code
#   JETSKI_ABB_KEY=<key>          resume an identity you already hold
#
# The member's brain (its own gateway — "this member's own brain"):
#   JETSKI_GATEWAY_URL JETSKI_GATEWAY_KEY JETSKI_MODEL [JETSKI_PROVIDER]
#   [JETSKI_GATEWAY_CA_CERT] [JETSKI_GATEWAY_INSECURE=1]
# The board: JETSKI_ABB_URL (default https://outbox.sh), JETSKI_MEMBER_NAME
# The run: FLEET_WORKSPACE (tools' root, absolute; default: $PWD at install),
#   [FLEET_SESSION] (session URL published on claim), [FLEET_LABELS]
#
# Service semantics (see README §"Standing fleet"):
#   - SIGTERM (bootout / reboot) drains an in-flight run back to the pool
#     — the member already treats SIGTERM exactly like Ctrl-C.
#   - KeepAlive {SuccessfulExit: false}: crash, OOM kill or transport
#     failure (exit 1) self-heals after ThrottleInterval (30s).
#   - A lead-side kill (exit 3, grants stripped server-side) leaves the
#     identity impotent — restarts can neither post nor claim — so the
#     retry-thrash is log noise, not danger. `uninstall` stops it; a
#     return to the swarm needs a fresh invite anyway (invites are 1-use).
#
# State layout (all outside the workspace; the workspace stays clean):
#   ~/Library/LaunchAgents/<label>.plist     0600 — it may carry keys
#   $FLEET_HOME/fleet/<name>/member.json     0600 — live key, cursors
#   $FLEET_HOME/fleet/<name>/data/           trajectory persistence
#   $FLEET_HOME/fleet/<name>/logs/member.log service output
#
# Example:
#   FLEET_WORKSPACE="$PWD" FLEET_INVITE=INV-3f9 \
#   JETSKI_GATEWAY_URL=http://127.0.0.1:18101 JETSKI_MODEL=anthropic:claude-demo \
#   sh scripts/fleet_launchd.sh install ./dist/jetskictl
set -e

FLEET_HOME="${FLEET_HOME:-$HOME/.jetskictl}"
LAUNCH_AGENTS="$HOME/Library/LaunchAgents"

# env forwarded verbatim into the service (only the ones that are set)
FWD_ENV="JETSKI_ABB_URL JETSKI_ABB_KEY JETSKI_MEMBER_NAME JETSKI_BOARD_INVITE \
JETSKI_GATEWAY_URL JETSKI_GATEWAY_KEY JETSKI_MODEL JETSKI_PROVIDER \
JETSKI_GATEWAY_CA_CERT JETSKI_GATEWAY_INSECURE \
http_proxy https_proxy no_proxy HTTP_PROXY HTTPS_PROXY NO_PROXY"

esc() { # XML-escape
  printf '%s' "$1" | sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g' \
    -e 's/>/\&gt;/g' -e 's/"/\&quot;/g'
}

usage() {
  sed -n '2,/^set -e$/p' "$0" | sed '$d'; exit 2
}

cmd="${1:-}"; case "$cmd" in
  install|plist) shift ;;
  status|uninstall) ;;
  *) usage ;;
esac

NAME="${JETSKI_MEMBER_NAME:-$(hostname -s)}"
safe=$(printf '%s' "$NAME" | tr -Cs 'A-Za-z0-9-' '-' | tr -d '\n' | sed -e 's/^-*//' -e 's/-*$//')
[ -n "$safe" ] || safe=member
label="com.jetskictl.member.$safe"
PLIST="$LAUNCH_AGENTS/$label.plist"
FLEET_DIR="$FLEET_HOME/fleet/$safe"
uid=$(id -u)

resolve_bin() {
  [ -n "$1" ] || { echo "usage: $0 $cmd /abs/path/to/jetskictl" >&2; exit 2; }
  bin=$(cd "$(dirname "$1")" && pwd)/$(basename "$1")
  [ -x "$bin" ] || { echo "not executable: $bin (build it: go build -o dist/jetskictl ./cmd/jetskictl)" >&2; exit 1; }
  case "$bin" in /*) ;; *) echo "internal: bin not absolute: $bin" >&2; exit 1 ;;
  esac
}

# gen_plist JETSKICTL_PATH — emits the agent definition on stdout.
gen_plist() {
  ws="${FLEET_WORKSPACE:-$PWD}"
  ws=$(cd "$ws" 2>/dev/null && pwd) || { echo "FLEET_WORKSPACE not a dir: $ws" >&2; exit 1; }

  # env carries identity/brain config; argv only fixes the paths (each value
  # is its own array item, so spaces in paths survive)
  arg() { printf '    <string>%s</string>\n' "$(esc "$1")"; }
  printf '<?xml version="1.0" encoding="UTF-8"?>\n'
  printf '<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">\n'
  printf '<plist version="1.0">\n<dict>\n'
  printf '  <key>Label</key><string>%s</string>\n' "$(esc "$label")"
  printf '  <key>ProgramArguments</key>\n<array>\n'
  arg "$bin"; arg member
  arg --workspace; arg "$ws"
  arg --state; arg "$FLEET_DIR/member.json"
  arg --data-root; arg "$FLEET_DIR/data"
  [ -n "${FLEET_SESSION:-}" ] && { arg --session; arg "$FLEET_SESSION"; }
  [ -n "${FLEET_LABELS:-}" ] && { arg --labels; arg "$FLEET_LABELS"; }
  printf '  </array>\n'
  printf '  <key>EnvironmentVariables</key>\n<dict>\n'
  for k in $FWD_ENV; do
    eval "v=\${$k:-}"
    [ -n "$v" ] && printf '    <key>%s</key><string>%s</string>\n' "$(esc "$k")" "$(esc "$v")"
  done
  printf '  </dict>\n'
  printf '  <key>WorkingDirectory</key><string>%s</string>\n' "$(esc "$ws")"
  printf '  <key>RunAtLoad</key><true/>\n'
  printf '  <key>KeepAlive</key><dict><key>SuccessfulExit</key><false/></dict>\n'
  printf '  <key>ThrottleInterval</key><integer>30</integer>\n'
  printf '  <key>ProcessType</key><string>Background</string>\n'
  printf '  <key>StandardOutPath</key><string>%s/logs/member.log</string>\n' "$(esc "$FLEET_DIR")"
  printf '  <key>StandardErrorPath</key><string>%s/logs/member.log</string>\n' "$(esc "$FLEET_DIR")"
  printf '</dict>\n</plist>\n'
}

case "$cmd" in
  install)
    resolve_bin "$@"
    mkdir -p "$FLEET_DIR/data" "$FLEET_DIR/logs" "$LAUNCH_AGENTS"
    if launchctl print "gui/$uid/$label" >/dev/null 2>&1; then
      echo "already loaded: $label — 'sh $0 uninstall' first" >&2; exit 1
    fi
    if [ ! -f "$FLEET_DIR/member.json" ] && [ -z "${FLEET_INVITE:-}" ] && [ -z "${JETSKI_ABB_KEY:-}" ]; then
      echo "no identity: pass FLEET_INVITE=<code> (first machine join) or JETSKI_ABB_KEY (resume)" >&2
      exit 1
    fi
    [ -n "${FLEET_INVITE:-}" ] && export JETSKI_BOARD_INVITE="$FLEET_INVITE"
    gen_plist > "$PLIST"
    chmod 600 "$PLIST"   # it can carry JETSKI_GATEWAY_KEY / an invite code
    launchctl bootstrap "gui/$uid" "$PLIST"
    echo "installed: $label"
    echo "  identity: $FLEET_DIR/member.json"
    echo "  log:      $FLEET_DIR/logs/member.log"
    echo "  status:   sh $0 status"
    if [ -n "${FLEET_INVITE:-}" ]; then
      echo "  note: 1-use invite is in the plist env — after the first run joins, reinstall WITHOUT FLEET_INVITE to scrub it"
    fi
    ;;
  plist)
    resolve_bin "$@"
    if [ -n "${FLEET_INVITE:-}" ]; then export JETSKI_BOARD_INVITE="$FLEET_INVITE"; fi
    gen_plist
    ;;
  status)
    out=$(launchctl print "gui/$uid/$label" 2>/dev/null || true)
    if [ -n "$out" ]; then printf '%s\n' "$out" | sed -n '1,12p'; else echo "not loaded: $label"; fi
    if [ -f "$FLEET_DIR/logs/member.log" ]; then
      echo "--- last log lines:"; tail -n 15 "$FLEET_DIR/logs/member.log"
    fi
    ;;
  uninstall)
    launchctl bootout "gui/$uid/$label" 2>/dev/null || launchctl remove "$label" 2>/dev/null || true
    rm -f "$PLIST"
    echo "uninstalled: $label"
    if [ "${1:-}" = "--purge" ]; then
      rm -rf "$FLEET_DIR"
      echo "purged identity $FLEET_DIR — rejoining needs a fresh invite"
    else
      echo "identity kept at $FLEET_DIR — reinstall resumes it"
    fi
    ;;
esac
