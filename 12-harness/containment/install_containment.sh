#!/bin/bash
# install_containment.sh — install the Jet Ski harness containment layer.
#
# What this does:
#   1. Generates the local CA (listener dir stays the single source of truth,
#      certs/ca.pem + certs/ca.key) by briefly starting the listener.
#   2. Appends a marked block to /etc/hosts mapping every curated remote host
#      to 127.0.0.1  — sudo required, idempotent.
#   3. OPTIONALLY (--trust-ca) adds the CA to the system keychain so the
#      language_server's non-gateway TLS dials (telemetry etc.) also
#      terminate at the listener cleanly. The gateway model path does NOT
#      need this: it trusts certs/ca.pem via AGY_LLM_GATEWAY_CA_CERT.
#
# Containment rules honored: the marked block is the only thing this script
# ever writes to /etc/hosts; remove_containment.sh removes exactly the block.
set -euo pipefail

HERE="$(cd "$(dirname "$0")" && pwd)"
HARNESS="$(dirname "$HERE")"
LISTENER="$HARNESS/listener/jetski-listener"
CERTS="$HARNESS/listener/certs"
HOSTS_FILE="${JETSKI_HARNESS_HOSTS:-/etc/hosts}"
BEGIN_MARK="# BEGIN JETSKI-HARNESS CONTAINMENT (jetski-harness)"
END_MARK="# END JETSKI-HARNESS CONTAINMENT (jetski-harness)"
REDIRECT_IP="${JETSKI_HARNESS_REDIRECT_IP:-127.0.0.1}"

if [[ ! -x "$LISTENER" ]]; then
  echo "listener binary missing: $LISTENER" >&2
  echo "build it first:  cd listener && go build -o jetski-listener ." >&2
  exit 1
fi

# --- 1. CA generation via the listener itself (single CA implementation) ---
if [[ ! -f "$CERTS/ca.pem" ]]; then
  echo "[containment] generating local CA in $CERTS ..."
  mkdir -p "$CERTS"
  PORT=$(python3 - <<'PY'
import socket
s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1]); s.close()
PY
)
  "$LISTENER" -addr "127.0.0.1:$PORT" -certs "$CERTS" -capture "$HERE/../listener/capture" >/dev/null 2>&1 &
  LPID=$!
  for _ in $(seq 1 40); do
    curl -sk -o /dev/null "https://127.0.0.1:$PORT/healthz" && break
    sleep 0.25
  done
  kill $LPID 2>/dev/null || true
  wait $LPID 2>/dev/null || true
fi
[[ -f "$CERTS/ca.pem" ]] || { echo "CA generation failed" >&2; exit 1; }
echo "[containment] CA ready: $CERTS/ca.pem"

# --- 2. /etc/hosts redirect block -------------------------------------------
if grep -qF "$BEGIN_MARK" "$HOSTS_FILE" 2>/dev/null; then
  echo "[containment] hosts block already present — leaving as-is."
  echo "               refresh with: remove_containment.sh && install_containment.sh"
else
  TMP=$(mktemp)
  cat >> "$TMP" <<EOF
$BEGIN_MARK
# jetski-harness: all recovered remote hosts -> $REDIRECT_IP (local listener)
EOF
  grep -Ev '^\s*(#|$)' "$HERE/hosts.redirect.txt" \
    | while read -r host; do
        [[ "$host" == 127.0.0.1 || -z "$host" ]] && continue
  printf '%s %s\n' "$REDIRECT_IP" "$host" >> "$TMP"; done
  echo "$END_MARK" >> "$TMP"
  if [[ -w "$HOSTS_FILE" ]]; then
    cat "$TMP" >> "$HOSTS_FILE"
  else
    echo "[containment] sudo required to append the block to $HOSTS_FILE"
    sudo tee -a "$HOSTS_FILE" < "$TMP" >/dev/null
  fi
  rm -f "$TMP"
  echo "[containment] hosts block installed in $HOSTS_FILE"
fi

# --- 3. optional system CA trust ---------------------------------------------
if [[ "${1:-}" == "--trust-ca" ]]; then
  echo "[containment] adding CA to system keychain (sudo)..."
  sudo security add-trusted-cert -d -r trustRoot \
    -k /Library/Keychains/System.keychain "$CERTS/ca.pem"
  echo "[containment] CA trusted system-wide. Remove later:"
  echo "  sudo security remove-trusted-cert -d '$CERTS/ca.pem'"
else
  cat <<'EOF'
[containment] system-wide CA trust NOT installed (fine for the gateway model
path). For the deep-interception of raw TLS telemetry dials, run:
  sudo security add-trusted-cert -d -r trustRoot \
    -k /Library/Keychains/System.keychain listener/certs/ca.pem
EOF
fi

cat <<EOF

[containment] installed. Now run the listener and point the binary at it:

  listener/jetski-listener -addr :8443 -upstream http://127.0.0.1:9000 \\
      -upstream-key \$KEY -models "your-model-a,your-model-b"

  export AGY_LLM_GATEWAY_URL=https://127.0.0.1:8443
  export AGY_LLM_GATEWAY_CA_CERT=$CERTS/ca.pem
  export AGY_LLM_GATEWAY_MODELS="your-model-a,your-model-b"
  export AGY_LLM_GATEWAY_TIER_FLASH_LITE=your-model-a
  export AGY_LLM_GATEWAY_TIER_FLASH=your-model-a
  export AGY_LLM_GATEWAY_TIER_PRO=your-model-b

Then launch language_server with its own env (ANTIGRAVITY_LS_ADDRESS /
ANTIGRAVITY_CSRF_TOKEN) and drive it with client/jetski_client.py.
See 12-harness/README.md for the full bring-up order.
EOF
