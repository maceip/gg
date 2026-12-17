#!/bin/bash
# release.sh — ship a clean Go build of the reconstituted engine.
#
# Proves, in one run:
#   1. vet + the full test suite pass;
#   2. a trimmed static-friendly binary builds with a version stamp;
#   3. the artifact depends on NOTHING outside the Go standard library
#      (go version -m lists zero deps) — nothing links or embeds the
#      200 MB Antigravity binary;
#   4. the artifact contains no blob filesystem references
#      (Antigravity.app / /Applications/Antigravity / app.asar / the
#      bundle's Contents/Resources/bin path);
#   5. the whole runtime is headless: the end-to-end agent loop runs in a
#      sanitized environment (env -i, minimal PATH) — no GUI, no session,
#      no Antigravity app, nothing but the process and its ports.
#
# Output: dist/jetskictl (+ sha256). Exit 0 = everything held.
set -euo pipefail
cd "$(dirname "$0")/.."

step() { printf '\n[release] %s\n' "$*"; }
die() { printf '\n[release] FAIL: %s\n' "$*" >&2; exit 1; }
cleanup_yard() { [ -n "${YARD:-}" ] && rm -rf "$YARD"; }
trap cleanup_yard EXIT

step "1/6 go vet"
go vet ./...

step "2/6 full test suite"
go test ./... -count=1 | grep -v "no test files"

step "3/6 build (trimpath, version-stamped)"
VERSION="$(git rev-parse --short HEAD 2>/dev/null || echo dev)"
mkdir -p dist
go build -trimpath -ldflags "-s -w -X main.version=${VERSION}" -o dist/jetskictl ./cmd/jetskictl
SHA="$(shasum -a 256 dist/jetskictl | cut -d' ' -f1)"
SIZE="$(du -h dist/jetskictl | cut -f1)"
echo "dist/jetskictl  ${VERSION}  ${SIZE}  sha256=${SHA}"
./dist/jetskictl version

step "4/6 dependency scan (stdlib only, zero modules)"
DEPS="$(go version -m dist/jetskictl | awk '$2 == "dep" { print $3 }')"
if [ -n "$DEPS" ]; then
	echo "$DEPS"
	die "artifact depends on non-stdlib modules"
fi
echo "zero non-stdlib dependencies"

step "5/6 blob-reference scan"
for PAT in "Antigravity.app" "/Applications/Antigravity" "app.asar" "Contents/Resources/bin" "language_server.pb.swift"; do
	if strings dist/jetskictl | grep -qF "$PAT"; then
		die "artifact references the Antigravity bundle: ${PAT}"
	fi
done
echo "no Antigravity bundle references in the artifact"

step "6/6 headless runtime smoke (env -i: no GUI, no session, no app bundle)"
YARD="$(mktemp -d /tmp/jetski-release.XXXXXX)"
mkdir -p "$YARD/ws"
echo "notes: shipped clean" > "$YARD/ws/notes.txt"
PORT_UP=18097
PORT_LS=5397
CLEAN_ENV="PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME=$HOME TMPDIR=${TMPDIR:-/tmp}"
env -i $CLEAN_ENV python3 scripts/demo_upstream.py "$PORT_UP" > "$YARD/up.log" 2>&1 &
UP_PID=$!
cleanup_smoke() {
	kill "${UP_PID:-}" "${LS_PID:-}" 2>/dev/null || true
	wait "${UP_PID:-}" "${LS_PID:-}" 2>/dev/null || true
}
trap cleanup_smoke EXIT
for i in $(seq 1 50); do
	curl -sf "http://127.0.0.1:${PORT_UP}/v1/models" > /dev/null 2>&1 && break
	sleep 0.2
done
curl -sf "http://127.0.0.1:${PORT_UP}/v1/models" > /dev/null \
	|| die "demo upstream did not start: $(tail -5 "$YARD/up.log")"
env -i $CLEAN_ENV ./dist/jetskictl serve --addr "127.0.0.1:${PORT_LS}" \
	--gateway "http://127.0.0.1:${PORT_UP}" --model demo-agent-model \
	--workspace "$YARD/ws" --csrf release-check --data-root "$YARD/data" \
	> "$YARD/serve.log" 2>&1 &
LS_PID=$!
for i in $(seq 1 50); do
	curl -sf "http://127.0.0.1:${PORT_LS}/healthz" > /dev/null 2>&1 && break
	sleep 0.2
done
CONV="$(env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME="$HOME" \
	./dist/jetskictl call --addr "127.0.0.1:${PORT_LS}" --csrf release-check \
	NewAgentConversation '{"projectId":"release"}' | sed -n 's/.*"conversationId": *"\([^"]*\)".*/\1/p')"
OUT="$(env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin HOME="$HOME" \
	./dist/jetskictl call --addr "127.0.0.1:${PORT_LS}" --csrf release-check \
	HandleUserInteraction "{\"conversationId\":\"${CONV}\",\"prompt\":\"read the notes\"}")"
echo "$OUT" | grep -q "FINAL: the notes say" || die "headless agent loop did not complete: $OUT"
echo "agent loop completed in a sanitized environment (read_file → fed back → FINAL)"

trap - EXIT
cleanup_smoke
cleanup_yard

printf '\n[release] PASS — dist/jetskictl %s  %s  sha256=%s\n' "$VERSION" "$SIZE" "$SHA"
printf '[release] clean stdlib-only Go build; no blob; headless; chaos-tested.\n'
