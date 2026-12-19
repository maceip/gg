#!/usr/bin/env bash
# Rebuild both the Cortex-hero architectural poster and full 260-node call graph of 13-reconstituted.
# Usage: ./build.sh [theme.json|theme-dark.json]
set -euo pipefail

cd "$(dirname "$0")"
THEME="${1:-theme.json}"

echo "[1/5] Extracting Go AST + go/types call graph from ../13-reconstituted using ${THEME}..."
go run ./extract -src ../13-reconstituted -theme "${THEME}" \
  -json callgraph.json \
  -d2 callgraph-full.d2 \
  -hero-json callgraph-cortex.json \
  -hero-d2 callgraph-cortex.d2

echo "[2/5] Rendering Cortex-hero poster (D2 TALA 2x3 grid) -> callgraph.svg..."
d2 --pad=56 --layout=tala --tala-seeds=1,2,3,4,5 callgraph-cortex.d2 callgraph.svg

echo "[3/5] Rendering full 260-node call graph (D2 TALA) -> callgraph-full.svg..."
d2 --pad=64 --layout=tala --tala-seeds=1,2,3,4,5 callgraph-full.d2 callgraph-full.svg

echo "[4/5] Assembling interactive explorer (Hero + Full modes) -> index.html..."
python3 - "${THEME}" <<'PY'
import json, sys

theme = json.load(open(sys.argv[1]))
full_json = open("callgraph.json").read()
hero_json = open("callgraph-cortex.json").read()
svg_hero = open("callgraph.svg").read()
svg_full = open("callgraph-full.svg").read()
tpl = open("viewer_template.html").read()

bg = theme.get("background", "#F6F3EC")
hx = bg.lstrip("#")
r, g, b = int(hx[0:2], 16), int(hx[2:4], 16), int(hx[4:6], 16)
is_dark = (0.299 * r + 0.587 * g + 0.114 * b) < 128

if is_dark:
    surface = "rgba(22, 24, 29, 0.96)"
    border = "rgba(255, 255, 255, 0.14)"
    ink, ink2, ink3 = "#F2EFE9", "#B8B2A8", "#847E75"
else:
    surface = "rgba(252, 249, 243, 0.96)"
    border = "rgba(44, 40, 36, 0.14)"
    ink, ink2, ink3 = "#24201C", "#5C564E", "#8C8479"

out = (tpl
    .replace("/*__BG__*/", bg)
    .replace("/*__SURFACE__*/", surface)
    .replace("/*__BORDER__*/", border)
    .replace("/*__INK__*/", ink)
    .replace("/*__INK2__*/", ink2)
    .replace("/*__INK3__*/", ink3)
    .replace("<!--__SVG_HERO__-->", svg_hero)
    .replace("<!--__SVG_FULL__-->", svg_full)
    .replace("/*__GRAPH_JSON__*/", full_json)
    .replace("/*__HERO_JSON__*/", hero_json)
    .replace("/*__THEME_JSON__*/", json.dumps(theme)))

open("index.html", "w").write(out)
PY

echo "[5/5] Rendering crisp 4K editorial poster -> callgraph.png (and callgraph-full.png)..."
CHROME="$(find "$HOME/Library/Caches/ms-playwright" -name "Google Chrome for Testing" -type f 2>/dev/null | head -n 1 || true)"
if [[ -n "${CHROME}" ]]; then
  python3 - "${THEME}" <<'PY'
import json, sys

theme = json.load(open(sys.argv[1]))
hero = json.load(open("callgraph-cortex.json"))
full = json.load(open("callgraph.json"))
bg = theme.get("background", "#F6F3EC")
hx = bg.lstrip("#")
r, g, b = int(hx[0:2], 16), int(hx[2:4], 16), int(hx[4:6], 16)
is_dark = (0.299 * r + 0.587 * g + 0.114 * b) < 128
ink = "#F2EFE9" if is_dark else "#231F1B"
ink2 = "#B8B2A8" if is_dark else "#5E574E"
ink3 = "#847E75" if is_dark else "#8E867B"
rule = "rgba(255,255,255,0.14)" if is_dark else "rgba(35,31,27,0.14)"

domain_order = ["control_plane", "cortex_core", "policy_safety", "tools", "swarm", "gateway"]
legend_items = []
for dk in domain_order:
    dt = theme["domains"][dk]
    legend_items.append(
        f'<span class="lg"><i style="background:{dt["containerStroke"]}"></i><b>{dt["title"]}</b></span>'
    )

svg_hero = open("callgraph.svg").read().replace(
    "<svg ", '<svg style="max-width:100%;max-height:100%;width:auto;height:auto;display:block;" ', 1
)
poster_html = f"""<!DOCTYPE html>
<html><head><meta charset="utf-8"><style>
  * {{ box-sizing: border-box; }}
  html, body {{
    margin: 0; width: 3840px; height: 2160px; overflow: hidden;
    background: {bg}; color: {ink};
    font-family: -apple-system, BlinkMacSystemFont, "SF Pro Display", "Helvetica Neue", Arial, sans-serif;
    -webkit-font-smoothing: antialiased;
  }}
  .frame {{
    width: 100%; height: 100%;
    padding: 56px 76px 48px;
    display: flex; flex-direction: column;
  }}
  header {{
    display: flex; justify-content: space-between; align-items: flex-end;
    padding-bottom: 24px; border-bottom: 2px solid {rule};
  }}
  .kicker {{
    font-size: 16px; font-weight: 650; letter-spacing: 0.28em;
    text-transform: uppercase; color: {ink3}; margin-bottom: 10px;
  }}
  h1 {{
    margin: 0; font-size: 54px; font-weight: 660; letter-spacing: -0.025em; line-height: 1.0;
  }}
  h1 em {{ font-style: normal; font-weight: 380; color: {ink2}; }}
  .right-meta {{ text-align: right; }}
  .stats {{ font-size: 20px; color: {ink2}; font-variant-numeric: tabular-nums; }}
  .stats b {{ color: {ink}; font-weight: 650; }}
  .sub {{ margin-top: 8px; font-size: 15px; letter-spacing: 0.12em; text-transform: uppercase; color: {ink3}; }}
  main {{
    flex: 1; min-height: 0;
    display: flex; align-items: center; justify-content: center;
    padding: 28px 0 22px;
  }}
  footer {{
    display: flex; justify-content: space-between; align-items: center;
    padding-top: 20px; border-top: 2px solid {rule};
  }}
  .legend {{ display: flex; flex-wrap: wrap; gap: 32px; align-items: center; }}
  .lg {{ display: inline-flex; align-items: center; gap: 11px; font-size: 16px; letter-spacing: 0.08em; color: {ink2}; }}
  .lg i {{ width: 14px; height: 14px; border-radius: 50%; display: inline-block; }}
  .lg b {{ font-weight: 620; color: {ink}; }}
  .edge-key {{ font-size: 16px; color: {ink2}; display: flex; gap: 28px; }}
</style></head>
<body>
  <div class="frame">
    <header>
      <div>
        <div class="kicker">Jet Ski · 13-Reconstituted · Static Call Surface</div>
        <h1>Cortex Architecture <em>&amp; Runtime Boundaries</em></h1>
      </div>
      <div class="right-meta">
        <div class="stats"><b>{hero["totalNodes"]}</b> clusters · <b>{hero["totalEdges"]}</b> flows · projected from <b>{full["totalNodes"]}</b> Go functions &amp; <b>{full["totalEdges"]}</b> verified edges</div>
        <div class="sub">google3/third_party/jetski · 18 packages · go/ast + go/types</div>
      </div>
    </header>
    <main>{svg_hero}</main>
    <footer>
      <div class="legend">{"".join(legend_items)}</div>
      <div class="edge-key"><span>━━ Direct Call</span><span>╌╌ Go Interface Seam</span><span>┄┄ Bootstrap DI</span></div>
    </footer>
  </div>
</body></html>"""
open("/tmp/jetski_poster_hero.html", "w").write(poster_html)

svg_full = open("callgraph-full.svg").read().replace(
    "<svg ", '<svg style="max-width:100%;max-height:100%;width:auto;height:auto;display:block;" ', 1
)
full_html = f'<html><body style="margin:0;background:{bg};display:flex;align-items:center;justify-content:center;width:100vw;height:100vh;">{svg_full}</body></html>'
open("/tmp/jetski_poster_full.html", "w").write(full_html)
PY
  "${CHROME}" --headless=new --disable-gpu --window-size=3840,2160 --screenshot="callgraph.png" "file:///tmp/jetski_poster_hero.html" 2>/dev/null
  "${CHROME}" --headless=new --disable-gpu --window-size=2400,2000 --screenshot="callgraph-full.png" "file:///tmp/jetski_poster_full.html" 2>/dev/null
  rm -f /tmp/jetski_poster_hero.html /tmp/jetski_poster_full.html
fi

echo "[6/6] Rendering 6-domain thumbnail poster -> callgraph-thumb.{d2,svg,png}..."
python3 - "${THEME}" <<'PY'
import json, sys, subprocess

theme = json.load(open(sys.argv[1]))
hg = json.load(open("callgraph-cortex.json"))
full = json.load(open("callgraph.json"))
hnodes = {n["id"]: n for n in hg["nodes"]}

edges = {}
for e in hg["edges"]:
    fn, tn = hnodes[e["from"]], hnodes[e["to"]]
    fd, td = fn["domain"], tn["domain"]
    if fd == td:
        continue
    k = (fd, td)
    if k not in edges:
        edges[k] = {"w": 0, "has_iface": False, "only_bootstrap": True}
    edges[k]["w"] += e["weight"]
    if not e.get("bootstrap"):
        edges[k]["only_bootstrap"] = False
    if e["kind"] == "interface" and e.get("interfaceName"):
        edges[k]["has_iface"] = True

titles = {
    "control_plane": "Control Plane\\n& CLI",
    "tools":         "Workspace\\nTools",
    "cortex_core":   "CORTEX\\nEngine & Cascade",
    "swarm":         "Subagents &\\nNative Swarm",
    "gateway":       "Model Gateway\\n& Codecs",
    "policy_safety": "Policy Guardian\\n& Vetting",
}
order = ["control_plane", "tools", "cortex_core", "swarm", "gateway", "policy_safety"]

lines = [
    "# Jet Ski 13-reconstituted — 6-Domain Thumbnail Architecture",
    "# Mathematically projected from 260 real Go functions & 358 verified edges.",
    "direction: right",
    f'style.fill: "{theme["background"]}"',
    "",
    'arch: "" {',
    "  grid-columns: 3",
    "  grid-gap: 120",
    "  style: { fill: transparent; stroke: transparent }",
    "",
]
for d in order:
    dt = theme["domains"][d]
    is_cortex = (d == "cortex_core")
    w, h, fs, sw = (420, 200, 42, 6) if is_cortex else (370, 175, 35, 4)
    lines.append(f'  {d}: "{titles[d]}" {{')
    lines.append(f"    width: {w}")
    lines.append(f"    height: {h}")
    lines.append(f'    style: {{ fill: "{dt["entryFill"]}"; stroke: "{dt["entryStroke"]}"; stroke-width: {sw}; border-radius: 24; font-color: "#FFFFFF"; font-size: {fs}; bold: true; shadow: true }}')
    lines.append("  }")
lines.append("}")
lines.append("")

for (fd, td), info in sorted(edges.items()):
    w = info["w"]
    if info["only_bootstrap"]:
        lines.append(f'arch.{fd} -> arch.{td} {{ style: {{ stroke: "#9C9286"; stroke-width: 3; stroke-dash: 5; opacity: 0.50 }} }}')
        continue
    stroke = "#AA3B60" if info["has_iface"] else "#2C2824"
    dash = "; stroke-dash: 10" if info["has_iface"] else ""
    sw = 7 if w >= 10 else (5 if w >= 4 else 4)
    lines.append(f'arch.{fd} -> arch.{td} {{ style: {{ stroke: "{stroke}"; stroke-width: {sw}; opacity: 0.90{dash} }} }}')

open("callgraph-thumb.d2", "w").write("\n".join(lines) + "\n")
subprocess.run(["d2", "--pad=56", "--layout=tala", "--tala-seeds=1,2,3,4,5", "callgraph-thumb.d2", "callgraph-thumb.svg"], check=True)

bg = theme["background"]
hx = bg.lstrip("#")
r, g, b = int(hx[0:2], 16), int(hx[2:4], 16), int(hx[4:6], 16)
is_dark = (0.299 * r + 0.587 * g + 0.114 * b) < 128
ink = "#F2EFE9" if is_dark else "#231F1B"
ink2 = "#B8B2A8" if is_dark else "#5E574E"
rule = "rgba(255,255,255,0.14)" if is_dark else "rgba(35,31,27,0.14)"

svg_s = open("callgraph-thumb.svg").read().replace(
    "<svg ", '<svg style="max-width:100%;max-height:100%;width:auto;height:auto;display:block;" ', 1
)
html = f"""<!DOCTYPE html>
<html><head><meta charset="utf-8"><style>
  * {{ box-sizing: border-box; }}
  html, body {{
    margin: 0; width: 1600px; height: 900px; overflow: hidden;
    background: {bg}; color: {ink};
    font-family: -apple-system, BlinkMacSystemFont, "SF Pro Display", "Helvetica Neue", Arial, sans-serif;
    -webkit-font-smoothing: antialiased;
  }}
  .wrap {{ width: 100%; height: 100%; padding: 36px 56px 32px; display: flex; flex-direction: column; }}
  header {{ display: flex; justify-content: space-between; align-items: baseline; padding-bottom: 14px; border-bottom: 2px solid {rule}; }}
  h1 {{ margin: 0; font-size: 40px; font-weight: 700; letter-spacing: -0.02em; }}
  h1 em {{ font-style: normal; font-weight: 400; color: {ink2}; }}
  .meta {{ font-size: 20px; color: {ink2}; font-weight: 500; }}
  main {{ flex: 1; min-height: 0; display: flex; align-items: center; justify-content: center; padding: 18px 0 6px; }}
</style></head>
<body>
  <div class="wrap">
    <header>
      <h1>Jet Ski <em>13-Reconstituted</em></h1>
      <div class="meta">6 domains · {full["totalNodes"]} Go functions · {full["totalEdges"]} calls</div>
    </header>
    <main>{svg_s}</main>
  </div>
</body></html>"""
open("/tmp/jetski_poster_thumb.html", "w").write(html)
PY
if [[ -n "${CHROME}" ]]; then
  "${CHROME}" --headless=new --disable-gpu --window-size=1600,900 --screenshot="callgraph-thumb.png" "file:///tmp/jetski_poster_thumb.html" 2>/dev/null
  rm -f /tmp/jetski_poster_thumb.html
fi

echo "Done: callgraph-thumb.{d2,svg,png}, callgraph.{svg,png}, callgraph-full.{d2,svg,png}, index.html"
