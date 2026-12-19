# 14-callgraph — Cortex Architecture Poster & Complete Static Call Graph of `13-reconstituted`

Built with **[Terrastruct D2](https://github.com/terrastruct/d2)** (`--layout=tala`) driven by a stdlib-only Go AST + `go/types` static analyzer (`extract/`) targeting `../13-reconstituted`.

## Three Verified Views (100% real `go/ast` + `go/types` extraction)
- **6-Box Thumbnail (`callgraph-thumb.png` / `callgraph-thumb.svg`)** — only the **6** color-coded architectural domains and their verified inter-domain edges (`1600×900` 16:9, readable even at 480px thumbnail scale).
- **Cortex Hero Poster (`callgraph.png` / `callgraph.svg`)** — **30** architectural clusters and **60** weighted call flows in a balanced 2×3 center-Cortex grid projected mathematically from all **260** Go functions & **358** edges, rendered as a crisp **3840×2160 16:9 4K** editorial print legible at a glance.
- **Full Surface (`callgraph-full.png` / `callgraph-full.svg`)** — every single one of the **260** functions/methods across **18** runtime packages and all **358** verified edges (**314** direct calls, **36** resolved Go interface seams, **7** handler refs, **1** goroutine).

## Outputs
- [`callgraph.png`](callgraph.png) — Framed 4K Cortex-hero editorial poster (readable unzoomed)
- [`callgraph.svg`](callgraph.svg) — Infinitely zoomable Cortex-hero vector SVG
- [`index.html`](index.html) — Self-contained interactive explorer with **Cortex Hero ↔ Full Surface** switcher, search, cluster drill-down, caller/callee tracing, domain isolation, and interface-seam filtering
- [`callgraph-full.png`](callgraph-full.png) / [`callgraph-full.svg`](callgraph-full.svg) — Complete 260-node full-surface renders
- [`callgraph-cortex.d2`](callgraph-cortex.d2) / [`callgraph-full.d2`](callgraph-full.d2) — Generated D2 sources
- [`callgraph-cortex.json`](callgraph-cortex.json) / [`callgraph.json`](callgraph.json) — Machine-readable JSON graphs

## Styling & Rebuilding
Edit colors, typography, or edge weights in [`theme.json`](theme.json) (or use [`theme-dark.json`](theme-dark.json)) and rebuild in one command:

```bash
./build.sh                  # Warm Parchment & Architectural Ink (default)
./build.sh theme-dark.json  # Obsidian Blueprint & Copper
node test_e2e.mjs           # Automated Chromium E2E verification (Hero + Full)
```
