# Armory runtime architecture: scaling cost and alternatives

Research note on the per-worker and per-launch costs measured while completing
the packaging milestones, and the architectures that avoid them. All numbers
are measured on macOS arm64 (Python 3.14, PyInstaller 6.22.3, quickjs 1.19.4)
with the corpus staged from `arsenal.lock.json`; they are relative costs, not
benchmarks of other machines.

## The problem, measured

Armory's frozen single-file artifact currently pays the PyInstaller onefile
extraction cost **every time a process starts**. The broker, the QuickJS
sandbox worker, and each adapter-worker lane are all separate processes of the
same executable (private worker roles), so every spawn pays it again.

| Event | onefile (current) | onedir (measured) | dev interpreter |
|---|---|---|---|
| Broker launch + `initialize` | ~2.1 s | **0.31 s** | ~0.05 s |
| First adapter-worker call (new lane) | ~1.9 s | 0.22 s | ~0.04 s |
| First `code_execute` (new QuickJS worker) | ~2.3 s | ~1.0 s (worker 0.17 s after state/corpus) | ~0.06 s |
| Warm `code_execute` (worker reused) | ~1–2 ms | ~2–4 ms | ~1 ms |
| Warm `capability_call` (lane reused) | ~10 ms | ~9 ms | ~1 ms |
| First stateful request: corpus materialize | ~0.61 s | ~0.61 s | ~0.61 s |
| Broker process-tree RSS | ~80 MB | ~77 MB | — |

Where the ~1.8 s onefile launch goes: the bootstrapper extracts the 23 MB
bundle into a fresh `_MEI*` temp directory on every start (an empty onefile
binary is ~0.5 s; warm `--help` is ~1.8 s; the disk cache only saves ~0.2 s
because extraction is copy/CPU bound). The Armory layer is ~0.2 s of it.

**Why this matters at scale.** The documented high-fan-out topology is 1
broker per ~20 agents (2 for ~30, 8 workspace-partitioned brokers for ~600),
with one private adapter-worker per scheduler lane and one QuickJS worker per
code lane (scale profiles: small = 4 adapter lanes, fleet = 8). Onefile turns
each of those process creations into a multi-second event:

- 8 brokers × ~2.1 s launch = ~17 s to arm a 600-agent fleet (sequential;
  parallel launch hides wall-clock but not CPU/temp-dir churn).
- 8 lanes × ~1.9 s = ~15 s of first-call latency per broker before the lane
  workers are warm, and each worker is re-spawned after a timeout.
- Every broker launch writes and cleans a fresh ~23 MB `_MEI*` tree, which is
  both CPU and a temp-directory churn cost.

The worker costs are not inherent to the design — they are the onefile
extraction cost multiplied by process count. The fix is architectural, not
micro-optimization.

## Alternatives

### 1. Onefile -> onedir + a tiny launcher (highest payoff, lowest risk)

PyInstaller **onedir** produces a directory of unpacked files plus a small
executable. There is no extraction on start.

Measured: broker launch + initialize **0.31 s** (vs 2.1 s), worker spawn
**0.17–0.22 s** (vs 1.9–2.3 s), RSS **77 MB** (vs 80 MB), **the same smoke and
dormancy checks pass**, and the same code is unchanged — only the build target
and packaging change.

The tradeoff is that the deliverable is a directory (or an archive an installer
unpacks once), not a single file. That is compatible with the stated "one
binary" preference if "one artifact" is the real requirement: ship one archive
(zip/pkg/msi) containing the onedir tree and either:

- put the onedir directory on disk at install time (natural Windows Installer
  / pkg layout — the "installer" is static files, no service, no autostart,
  consistent with the no-persistence dormancy design), or
- keep the single-file distribution but have the first run extract to a
  per-user install directory and launch from there (a self-extracting
  launcher; pay the extraction once per version, not per process).

With onedir the fleet arming cost drops from tens of seconds to roughly the
cost of 8 process starts (~2.5 s total, mostly parallel), and each new lane
worker is ~0.2 s instead of ~2 s. This alone removes almost all of the
scaling cost the user is reacting to, and it is a packaging change, not a
rewrite.

### 2. In-process QuickJS sandbox (removes the QuickJS worker process entirely)

`quickjs.Context` can be created and evaluated in-process. Measured: a fresh
context + the full Armory `BOOT` preamble + one guest call takes **0.39 ms**
(vs ~2.3 s for a frozen worker spawn), and QuickJS eval **releases the GIL**
(45 of ~53 ticker wakeups fired during a 0.53 s eval), so it does not stall
the broker's event loop.

Constraints found while testing:

- `Context.set_time_limit()` works for pure JS (an infinite loop raised
  `InternalError: interrupted` after ~1 s) but **cannot be combined with the
  Python host-binding callbacks** — calling into Python with a time limit set
  raises `InternalError: Can not call into Python with a time limit set`. A
  timeout for code-mode therefore needs either a watchdog thread that can
  interrupt the context (the C binding exposes no interrupt API today) or
  running the eval in a worker thread with an OS-level kill — i.e. the
  process isolation is easy to keep and the in-process path needs a small
  amount of binding work to enforce timeouts safely.
- `Context.set_memory_limit()` works well (an allocating loop raised
  `InternalError: out of memory`).
- Guest globals are QuickJS's standard JS built-ins only (no `process`,
  `require`, `fetch`, `WebSocket`), same as the worker today.

Conclusion: in-process execution is viable and would make code-mode calls
sub-millisecond, but the current out-of-process worker is the right safety
boundary for untrusted JS *unless* a hard interrupt is available. Best use:
use in-process QuickJS only when the broker is not frozen (dev/test), or add
a watchdog-based interrupt to the binding before moving code-mode in-process.
With onedir, the out-of-process worker spawn is only ~0.2 s and is paid once
per lane, so the in-process change is optional.

### 3. Persistent worker pool / shared worker daemon

Instead of one QuickJS and one adapter worker per scheduler lane, run a small
fixed pool of N workers (N = min(lanes, profile cap)) started at broker
startup and kept warm for the broker's lifetime, with the same one-shot
retire-on-timeout policy. This bounds worker count independently of lane count
and removes the "first call per lane" cost (the pool is warmed in parallel
with `initialize`). It does not fix onefile's launch cost (each pooled worker
still extracts); pair it with onedir. With onedir the benefit is small
(~0.2 s per worker, once), so this is a second-order optimization.

### 4. Native runtime rewrite (Go/Rust)

The engine, tool surface, and MCP transport already exist in Go in the
`orchestrator` tree, and a native Armory binary (a Go MCP server wrapping the
same corpus schema and capability adapters, or a small embeddable JS engine
like goja/QuickJS bindings) would start in single-digit milliseconds with no
extraction and no CPython, and one static binary per platform.

Cost: the 14 offline adapters and corpus/manifest logic are Python
(`~1.4k` lines plus the registry/models); rewriting them is the scope of the
optional Milestone 5 in the original plan. It removes the Python runtime
dependency and the PyInstaller extraction entirely, and gives the same
binary-per-platform shape the jet-ski Go tree already uses. Given onedir gets
launch to 0.31 s without a rewrite, this is only worth it if Python runtime
size (~77 MB RSS, ~41 MB on disk) or supply-chain surface is the concern.

## Recommendation (landed)

1. **Done — onedir is the default release target** (`release/build.py`), with
   one deterministic archive per platform (`release/package.py`:
   `armory-mcp-macos-arm64.tar.gz` / `armory-mcp-windows-x64.zip`). Measured
   launch on the extracted archive: ~0.29 s median (vs ~2.1 s onefile); worker
   spawn ~0.2 s (vs ~2 s); same smoke/dormancy behavior. See `release/README.md`.
   Onefile remains available via `--mode onefile` as a portable single file.
   Signing (`release/sign.py`) now signs every Mach-O in the onedir tree
   bottom-up (hardened runtime for real Developer ID; ad-hoc skips hardened
   runtime because it has no Team ID) and the launcher `.exe` on Windows;
   `release/compose.py` records the shipped archive digest and
   `layout: onedir-archive`. The CI workflow builds, signs, packages, extracts
   and smoke-tests the archive, then composes metadata from it.
2. **Keep the out-of-process QuickJS worker** (now reused per lane) as the
   safety boundary; revisit in-process QuickJS only if code-mode latency needs
   to be sub-millisecond, and only with a hard interrupt mechanism.
3. **Leave the Go rewrite as an explicit later option** (Milestone 5) if
   binary size/startup floor or Python runtime surface becomes a requirement.

## What was already fixed

- `armory_code_execute` spawned a one-shot QuickJS worker per call; it now
  reuses one worker per lane (fresh QuickJS context per call, retire and
  respawn on timeout/failure), so warm calls are ~1–2 ms after the first
  ~2.3 s spawn (frozen onefile) or ~0.17 s worker spawn (onedir).
- Adapter workers were already reused per scheduler lane; their first call
  still pays the onefile extraction cost (~1.9 s), which onedir reduces to
  ~0.2 s.
