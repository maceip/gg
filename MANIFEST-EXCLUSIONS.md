# Manifest exclusions — what this public copy omits

This export is a faithful copy of the private working archive except for the
items below. Everything omitted is preserved verbatim in the private archive
(local only; not part of this repository).

## GitHub hard limits

- `05-disassembly/full/10-third_party.s` — 158,086,394 B. GitHub rejects any
  file over 100 MB. The other nine `full/` slices and the 26 MB
  `SYMBOL-INDEX-ida.txt` are included.
- `05-disassembly/full/12-go-stdlib-and-other.s` — 103,188,807 B. Same limit.

## Raw binary content (deliberate, size-independent)

- `05-disassembly/*.bin` — the ten raw code-byte slices (one per disassembled
  function, 192–2112 B each) backing the included `.s` listings. Raw
  extracted code bytes serve no purpose that the listings and the original
  binary (still in the installed app bundle) don't already serve.

## Not reverse-engineering output

- `jetski-site/` — 24 MB product landing-page snapshot. Not an artifact of
  this analysis; kept in the archive only.
- `.workbuddy-ai/`, `.DS_Store` — local tooling metadata and Finder state.

## History

- Git history (~140 MB, including earlier versions of the large listings) —
  this repository starts with a fresh initial commit. The archive's full
  history (8 commits) travels with the private archive.

Everything else in the archive is tracked here unchanged, paths identical.
