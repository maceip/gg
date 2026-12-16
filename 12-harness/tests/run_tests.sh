#!/bin/bash
# run_tests.sh — build the listener and run the full harness test suite.
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
HARNESS="$(dirname "$HERE")"

( cd "$HARNESS/listener" && go vet ./... && go build -o jetski-listener . )
python3 "$HERE/test_harness.py"
