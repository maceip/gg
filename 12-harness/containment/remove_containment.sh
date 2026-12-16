#!/bin/bash
# remove_containment.sh — remove ONLY the harness's marked host block.
#
# Deletes the lines between (and including) the BEGIN/END JETSKI-HARNESS
# markers in /etc/hosts. Nothing else in the file is touched. The original
# /etc/hosts is backed up next to it first.
set -euo pipefail

HOSTS_FILE="${JETSKI_HARNESS_HOSTS:-/etc/hosts}"
BEGIN_MARK="# BEGIN JETSKI-HARNESS CONTAINMENT (jetski-harness)"
END_MARK="# END JETSKI-HARNESS CONTAINMENT (jetski-harness)"
HERE="$(cd "$(dirname "$0")" && pwd)"
STRIP="$HERE/strip_hosts.py"

if ! grep -qF "$BEGIN_MARK" "$HOSTS_FILE" 2>/dev/null; then
  echo "[containment] no harness block in $HOSTS_FILE — nothing to do."
  exit 0
fi

if [[ -w "$HOSTS_FILE" ]]; then
  python3 "$STRIP" "$HOSTS_FILE" "$BEGIN_MARK" "$END_MARK"
else
  echo "[containment] $HOSTS_FILE is root-owned; using sudo."
  sudo python3 "$STRIP" "$HOSTS_FILE" "$BEGIN_MARK" "$END_MARK"
fi

echo "[containment] hosts restored. Optionally also remove system CA trust:"
echo "  sudo security remove-trusted-cert -d listener/certs/ca.pem"
