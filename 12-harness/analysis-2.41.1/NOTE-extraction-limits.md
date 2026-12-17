# Extraction limits against the 2.41.1 build

`07-tools/extract_jetski.py` ran against the installed 2.41.1 binary with
partial success. Status per artifact in this directory:

| Artifact | Status |
|---|---|
| `proto_files.json` | **good** — 183 FileDescriptorProtos decoded (169 in 2.32.1) |
| `harness_facts.json` | **good** — mined from rodata strings: hosts, 416 LanguageServerService method paths, 58 env knobs, 1,783 JSON schema pairs, verbatim evidence lines. This is what the harness uses. |
| `go_functions.txt`, `go_packages.txt`, `key_messages.txt`, `api_surface.txt` | **degraded** — pclntab func-name extraction did not port to this build |

Why: the 2.41.1 binary is built with a newer Go toolchain than 2.32.1
(2.32.1: `go1.28-20261102-RC00 cl/1012564305`, magic `0xfffffff1`). On 2.41.1
the extractor finds a pcHeader with a sane `nfunc=217223` but reads
`funcnameOffset=0` and yields only 8 function names — i.e. the pcHeader
layout it assumes no longer matches this build's runtime, so `ftab`/funcname
resolution fails. The extractor needs a pcHeader layout re-derivation for the
newer toolchain to recover the per-function symbol map (the 2.32.1-era
`__lrodata_gopcln` offsets shifted).

No harness functionality depends on the function-name table: the listener,
containment host list, and client knobs are all grounded in
`harness_facts.json` (rodata strings) and `proto_files.json` (descriptors),
both of which extracted cleanly.

## Update — 2026-12-17

The existing `07-tools/extract_symbols.py` successfully recovered all 217,223
function entries in 2.41.1; it already handles the leading zero/padding
field in the pcHeader. The degraded artifact status above applies to
`extract_jetski.py` output, not the recoverability of the binary itself.
See [the current orchestration trace](../../06-reports/ORCHESTRATION-COMMAND-TRACE.md)
for validated current-build addresses and reproducible call extraction.
