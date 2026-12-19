# Fleet gap ledger — truth, bounds, and the remediation loop

The measured-gap ledger for the autonomous-remediation program. Every code
change in the program cites a row here; nothing lands that a row did not
demand (owner-corrected Phase 1, 2026-12-17: correctness first, autonomy
later).

**Baselines.** ABB is frozen at committed HEAD `fc312b2` — the five
territory/engagement ops are uncommitted WIP, preserved verbatim on branch
`wip/territory-engagement` (commit `c1f3954`, pushed) pending the owner's
decision; they are NOT part of this baseline. Jetski working line:
`task/board-members`; correctness branch: `task/p0-truth-first`.

**Finding source:** an external review (2026-12-17) built both systems,
ran the suites, and reproduced the findings below with real processes;
each row is independently re-verified here before its fix lands.

---

## Finding 1 — false completion (Critical) — **FIXED**

A turn that exhausted its 24-step bound — or whose model only ever emitted
empty output — ended with a **nil error**, and the member's `done` gate
keyed on that alone: `cortex/engine.go` returned the end-note
(`"turn ended at MaxSteps=24 without a final answer"`) as the *summary*
with `nil`; `manager.HandleUserInteraction` forwarded nil as success
(`cortex/manager.go:162`); `memberRunner` mapped it to a `done` result
(`cmd/jetskictl/main.go:499-511`), unlocking dependent tasks.

- **Red reproduction (assertion-level, 2026-12-17):**
  `cortex TestTurnWithoutFinalAnswerFails` — both variants:
  `err = <nil>, want cortex.ErrNoFinalAnswer`;
  `cmd/jetskictl TestMemberRunnerRefusesUnfinishedTurn` —
  `RunTask err = <nil>`.
- **Fix:** `cortex.ErrNoFinalAnswer` — RunTurn's contract is now *nil
  error iff a final answer was produced*: step-bound exhaustion returns the
  sentinel, and empty model output is no longer treated as an answer (the
  turn retries to the bound). The manager and member needed no change —
  their error paths already release-with-checkpoint — and those properties
  now have tests pinning them.
- **Green:** both tests pass; full suite ok; `go vet` clean; `-race` clean
  on `cortex` and `cmd/jetskictl`.
- **Stays open as P0-2 (next row):** a model can still *summarize* "I
  failed" in prose — that is a genuine final answer of a failed-at-work
  turn. `done` for repair-class tasks must additionally require an
  independent verification that re-checks the condition itself.

## Finding 2 — incorrect machine selection (Critical) — OPEN

Claim labels match ANY listed label (`ABB contract: "labels: match any
listed label"`), so an overlapping label let Machine B claim Machine A's
task. Plan: disjoint exact `machine:<id>` labels as a dispatch convention;
runner refuses on target mismatch. Red test first: two overlapping-label
tasks, wrong member must not claim.

## Finding 3 — lost human decisions (Critical) — OPEN

An unblock answer stays in the board's notes but the member's execution
prompt contains only the task body (`memberRunner` feeds `t.Body` alone) —
a negative answer never reaches the runtime that re-attempts the work.
Plan: the member's turn must include the task's decision thread (existing
notes carrier, read via the existing `show` op). Red test: block → answer
"no, do not X" → unblock → the re-attempt's model context must contain the
answer; behavior must differ accordingly.

## Finding 4 — ineffective cancellation (Critical) — OPEN

A lead-side kill strips grants server-side, but a member mid-turn kept
running to "completion." Plan: member liveness check on the checkpoint
cadence cancels the engine context promptly; settles report killed. Red
test: kill a slow turn → task must not reach `done`, member exits with
`ErrKilled`, lease lapses to the successor.

## Finding 5 — unbounded retries across restarts (High) — OPEN

The three-attempt block lives in a per-process map
(`member.go fails map[string]int`); observed 7 executions across restarts.
Plan: count predecessor failure-checkpoints from the task's own history
(`show` notes) — durable bounds with no ABB change. Red test across member
instances sharing one task.

## Finding 6 — duplicate dispatch (High) — OPEN

Retrying a failed two-item dispatch duplicated the first task — the
spec→task posting path is not idempotent. Plan: idempotency key on task
creation via the existing write-idem. Red test: interrupted two-item
dispatch, retry → exactly two tasks exist.

## Finding 7 — incorrect cost accounting (High) — OPEN

`RunResult.CostTokens` carries the manager's **cumulative** counter
(`manager.go:141-161`), presented as per-task consumption — 12.5×
overstatement in a 24-task exercise. Plan: per-turn cost window.

## Deferred rows (reviewer's P2/P3, adopted)

Request amplification on lead status refresh (sequential per-task
lookups; 24 tasks × 2 Hz = 48 req/s vs ABB's 30 sustained/address),
unbounded in-memory conversation retention in standing members, subagent
hub entries without removal, board storage pressure under continuous
operation, events-driven reconciliation, then autonomy/cascading/learning
— each must **demonstrate outcome improvement before expansion** (P3).
The `MakeTask` `needs` parameter stays deferred until the ledger shows it
is the highest-value missing capability. The superseded paper-mission
design (operator supplying the loop's intelligence) is replaced by these
truth-first rows.
