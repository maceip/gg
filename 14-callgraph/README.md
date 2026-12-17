# 14-callgraph — Complete Static Call Graph of `13-reconstituted`

Built with **[Terrastruct D2](https://github.com/terrastruct/d2)** (`--layout=tala`) driven by a stdlib-only Go AST + `go/types` static analyzer (`extract/main.go`) targeting `../13-reconstituted`.

## Surface Mapped (100% real AST + `go/types` extraction)
- **18** runtime Go packages
- **260** functions & methods
- **358** verified call edges (**314** direct calls, **36** resolved Go interface seams, **7** handler/function refs, **1** goroutine spawn)

## Outputs
- [`index.html`](index.html) — Self-contained interactive pan/zoom/search/trace viewer embedding the D2 SVG and `callgraph.json`
- [`callgraph.svg`](callgraph.svg) — Infinitely zoomable styled vector SVG rendered by D2 (TALA layout)
- [`callgraph.png`](callgraph.png) — High-resolution poster snapshot
- [`callgraph.d2`](callgraph.d2) — Generated Terrastruct D2 source
- [`callgraph.json`](callgraph.json) — Machine-readable nodes, signatures, file/line ranges, and edges

## Styling & Rebuilding
Edit colors, typography, or edge weights in [`theme.json`](theme.json) (or switch to [`theme-dark.json`](theme-dark.json)) and rebuild in one command:

```bash
./build.sh                  # Warm Parchment & Architectural Ink (default)
./build.sh theme-dark.json  # Obsidian Blueprint & Copper
node test_e2e.mjs           # Automated Chromium E2E verification
```
