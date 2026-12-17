#!/usr/bin/env bash
# Rebuild the complete 13-reconstituted static call graph (D2 + SVG + PNG + interactive viewer).
# Usage: ./build.sh [theme.json|theme-dark.json]
set -euo pipefail

cd "$(dirname "$0")"
THEME="${1:-theme.json}"

echo "[1/4] Extracting Go AST + go/types call graph from ../13-reconstituted using ${THEME}..."
go run ./extract/main.go -src ../13-reconstituted -theme "${THEME}" -json callgraph.json -d2 callgraph.d2

echo "[2/4] Rendering Terrastruct D2 (TALA layout) -> callgraph.svg..."
d2 --pad=64 --layout=tala --tala-seeds=1,2,3,4,5 callgraph.d2 callgraph.svg

echo "[3/4] Assembling self-contained interactive viewer -> index.html..."
python3 - "${THEME}" <<'PY'
import json, sys

theme_path = sys.argv[1]
theme = json.load(open(theme_path))
graph_json = open("callgraph.json").read()
svg = open("callgraph.svg").read()
tpl = open("viewer_template.html").read()

bg = theme.get("background", "#F6F3EC")
# Detect light vs dark theme from background luminance
hx = bg.lstrip("#")
r, g, b = int(hx[0:2], 16), int(hx[2:4], 16), int(hx[4:6], 16)
is_dark = (0.299 * r + 0.587 * g + 0.114 * b) < 128

if is_dark:
    surface = "rgba(22, 24, 29, 0.96)"
    border = "rgba(255, 255, 255, 0.14)"
    ink = "#F2EFE9"
    ink2 = "#B8B2A8"
    ink3 = "#847E75"
else:
    surface = "rgba(252, 249, 243, 0.96)"
    border = "rgba(44, 40, 36, 0.14)"
    ink = "#24201C"
    ink2 = "#5C564E"
    ink3 = "#8C8479"

out = (tpl
    .replace("/*__BG__*/", bg)
    .replace("/*__SURFACE__*/", surface)
    .replace("/*__BORDER__*/", border)
    .replace("/*__INK__*/", ink)
    .replace("/*__INK2__*/", ink2)
    .replace("/*__INK3__*/", ink3)
    .replace("<!--__SVG__-->", svg)
    .replace("/*__GRAPH_JSON__*/", graph_json)
    .replace("/*__THEME_JSON__*/", json.dumps(theme)))

open("index.html", "w").write(out)
PY

echo "[4/4] Rendering high-resolution poster snapshot -> callgraph.png..."
CHROME="$(find "$HOME/Library/Caches/ms-playwright" -name "Google Chrome for Testing" -type f 2>/dev/null | head -n 1 || true)"
if [[ -n "${CHROME}" ]]; then
  python3 - "${THEME}" <<'PY'
import json, sys
theme = json.load(open(sys.argv[1]))
bg = theme.get("background", "#F6F3EC")
svg = open("callgraph.svg").read()
html = f'<html><body style="margin:0;background:{bg};display:flex;align-items:center;justify-content:center;width:100vw;height:100vh;">{svg.replace("<svg ", "<svg style=\"max-width:100%;max-height:100%;width:auto;height:auto;\" ", 1)}</body></html>'
open("/tmp/jetski_callgraph_poster.html", "w").write(html)
PY
  "${CHROME}" --headless=new --disable-gpu --window-size=2200,1800 --screenshot="callgraph.png" "file:///tmp/jetski_callgraph_poster.html" 2>/dev/null
  rm -f /tmp/jetski_callgraph_poster.html
else
  echo "  (skipped callgraph.png: headless Chrome not found)"
fi

echo "Done: callgraph.d2, callgraph.svg, callgraph.png, callgraph.json, index.html"
