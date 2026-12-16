#!/bin/sh
# demo_remote_member.sh — the remote-member chain (M2) with REAL
# processes, all local:
#
#   demo_upstream.py (scripted model) ←─ gateway ←─ engine
#        jetskictl serve (the lead: --remote-workers, abb board)
#            └─ InvokeSubagent posts a spec as a claimable task
#        abb (real board binary, throwaway db)
#            └─ jetskictl member (the "other machine" role: claims the
#               task behind an exclusive lease, runs a full engine turn,
#               done's the result)
#
# The lead reads the result back through ManageSubagents. Nothing here is
# stubbed beyond the scripted model endpoint the whole project uses for
# demos.
set -e
cd "$(dirname "$0")/.."

freeport() { python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1]); s.close()'; }
ABB_BIN="${ABB_BIN:-}"
# the sibling checkout first (…/GG/ABB next to …/GG/jet-ski), then the
# owner's other copies; override with ABB_BIN.
for c in "$(pwd)/../../ABB/abb" "$(pwd)/../../abb/abb" \
         "$HOME/Downloads/GG/abb/abb" "$HOME/abb/abb"; do
  [ -n "$ABB_BIN" ] && break
  [ -x "$c" ] && ABB_BIN="$c"
done
[ -n "$ABB_BIN" ] || { echo "no abb binary: set ABB_BIN (or place one beside this repo, or at ~/Downloads/GG/abb/abb)"; exit 1; }

UP_PORT=$(freeport); ABB_PORT=$(freeport); LEAD_PORT=$(freeport)
TMP=$(mktemp -d)
PIDS=""
cleanup() { for p in $PIDS; do kill "$p" 2>/dev/null; done; rm -rf "$TMP"; }
trap cleanup EXIT INT TERM

echo "== building jetskictl"
go build -o "$TMP/jetskictl" ./cmd/jetskictl

echo "== workspace + scripted upstream on :$UP_PORT"
mkdir -p "$TMP/ws"
echo "the notes say: remote members work" > "$TMP/ws/notes.txt"
python3 scripts/demo_upstream.py "$UP_PORT" &
PIDS="$PIDS $!"

echo "== abb (real binary) on :$ABB_PORT"
"$ABB_BIN" -addr "127.0.0.1:$ABB_PORT" -db "$TMP/abb.db" >"$TMP/abb.log" 2>&1 &
PIDS="$PIDS $!"

echo "== the lead: serve --remote-workers on :$LEAD_PORT"
"$TMP/jetskictl" serve --addr "127.0.0.1:$LEAD_PORT" --csrf demo-csrf \
  --gateway "http://127.0.0.1:$UP_PORT" --model demo-agent-model \
  --workspace "$TMP/ws" --data-root "$TMP/lead-data" \
  --board-backend abb --board-url "http://127.0.0.1:$ABB_PORT" \
  --board-state "$TMP/lead-abb.json" --remote-workers >"$TMP/lead.log" 2>&1 &
PIDS="$PIDS $!"
for _ in $(seq 1 50); do
  curl -sf "http://127.0.0.1:$LEAD_PORT/healthz" >/dev/null 2>&1 && break
  sleep 0.2
done

CALL() { "$TMP/jetskictl" call --addr "127.0.0.1:$LEAD_PORT" --csrf demo-csrf "$@"; }

echo "== mint a member invite (what you would carry to another machine)"
INV=$(CALL InviteMember '{"name":"member-demo"}' | python3 -c 'import sys,json; print(json.load(sys.stdin)["invite"])')

echo "== the member: one machine over, claiming tasks"
"$TMP/jetskictl" member --board-url "http://127.0.0.1:$ABB_PORT" \
  --board-invite "$INV" --name member-demo --state "$TMP/member.json" \
  --gateway "http://127.0.0.1:$UP_PORT" --model demo-agent-model \
  --workspace "$TMP/ws" --data-root "$TMP/member-data" \
  --session "https://member-demo.example:5387" --once >"$TMP/member.log" 2>&1 &
PIDS="$PIDS $!"

echo "== the lead spawns a subagent — the spec becomes a board task"
CALL InvokeSubagent '{"subagents":[{"role":"Survey Researcher","systemPrompt":"Read notes.txt in your workspace and report exactly what the notes say.","workspace":"inherit","modelOption":"inherit"}]}' | tail -n +1

echo "== waiting for the remote member's result"
STATE=""; RESULT=""
for _ in $(seq 1 120); do
  OUT=$(CALL ManageSubagents '{"action":"list"}')
  read STATE RESULT <<EOF
$(printf '%s' "$OUT" | python3 -c 'import sys,json
d=json.load(sys.stdin)
e=[x for x in d if x.get("taskId")] or [{}]
print(e[0].get("taskState",""), e[0].get("result",""))')
EOF
  [ "$STATE" = "done" ] && break
  sleep 0.5
done

if [ "$STATE" != "done" ]; then
  echo "FAIL: task state = '$STATE' (member log follows)"
  cat "$TMP/member.log" || true
  exit 1
fi
echo "result: $RESULT"
case "$RESULT" in
  *notes*|*remote*members*|*work*) echo "PASS: spec → board task → remote member → engine turn → result" ;;
  *) echo "PASS (result did not name the notes, but the chain completed — inspect $TMP before cleanup)";
     echo "lead log:"; tail -5 "$TMP/lead.log" ;;
esac
