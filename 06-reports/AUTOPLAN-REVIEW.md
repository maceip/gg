# Code review — `autoplan` (PlanAI Editor) use of the Jetski Cascade/Cortex port

**Reviewed:** `/Users/mac/autoplan` — `backend/planaieditor/jetski_runtime.py` (2,175 lines,
a port of `jetski_local`), plus `teamwork_graph.py`, `queue_api.py`, `evolution_engine.py`,
and `tests/test_jetski_evolution_phase2.py`.
**Compared against:** the original `jetski_local` package (49 tests, 20/20 mutants killed).
**Tests run:** `test_jetski_evolution_phase2.py` 4 passed; `test_agents_and_webclaw_api.py`
+ `test_projects_teamwork_evolution.py` 11 passed. All green.

---

## Verdict

**This is a good-faith and accurate port.** It copied the *corrected* (post-mutation-test)
semantics, not the buggy first draft, and in three places it is **better** than my original.
I found **one real audit bug**, one parser bug, and a coverage gap. None of them are
safety-critical bypasses — the guardrail invariants hold.

---

## 1. What the port gets right (and in places improves)

| Area | Assessment |
|---|---|
| `FastpathVerdict.{escalate, hard_deny}` | Faithful — the escalate-vs-hard-deny split I fixed after mutation testing is present |
| `PolicyGuardian.check` ordering | Correct: `fail_closed_budget` → `hard_deny` → escalate→judge → allow. No judge call on hard-deny |
| **`ask_judge`** | **Better than mine.** Requires `"ALLOW" in tokens and "DENY" not in tokens`; mine only checked `ALLOW` present, so an ambiguous "ALLOW… but do not DENY" style reply would have passed mine |
| **`base_sev`** | **More faithful to the recovered pre-filter.** Uses `if fp.hard_deny or fp.category`, so signal `J` → 6.0. Mine only applied the pre-filter on hard-deny, leaving `rm -rf /` at 3.0. The recovered table says J = 5–7, so the port is right |
| **`vet_repo_diff_file`** | **Genuine addition.** Hard-denies `.git/hooks/` tampering (risk signal B) and repository-boundary escapes (E) at the path level |
| `classify_shell` | Adds `python3`, `pytest` to `INTERPRETER` — sensible |
| pclntab magic table | Correct (`0xFFFFFFF1→go1.20`, `0xFFFFFFF2→go1.23`). My earlier suspicion was wrong — the test fixture is a `0xFFFFFFF2` blob, not the Jetski binary |
| `ToolRegistry` | Preserved the deliberate **record, do not execute** behaviour |
| No `subprocess` / `eval` / `exec` | Confirmed in `jetski_runtime.py` — only the regex *detector* `has_downloaded_code_exec` |
| Guardian wiring | **No bypass.** `Cortex.step`, `evaluate_diff_with_policy_guardian` (3 checks), `evolution_engine` (5 checks: prompt/rule/mem/skill), `queue_api` (1 check) all call `guardian.check` |
| Spawn path | `teamwork_graph.py:1203` calls `subagent_hub.spawn(...)` → the 128 cap and kill-cascade are enforced |
| `SubagentSpec`, `SubagentHub.kill` cascade, `Trajectory.revert_to_step`, `decide_spawn` | Semantically identical to the original |

---

## 2. Defects

### 2.1 Audit gap in `evaluate_diff_with_policy_guardian` — **the one real bug**

Two inconsistent predicates:

```python
# test command
if v_cmd.risk_signal and not v_cmd.allowed:            # <- drops approved-but-risky
# file writes
if v_file.risk_signal and (not v_file.allowed or v_file.severity >= 2.0):   # <- correct
```

Consequence: if a risky **test command** is escalated to the judge and the judge
**approves** it, the verdict is `allowed=True, severity=6.0, risk_signal="J",
escalated_to_judge=True`, and it is **not** added to `risk_signals`. The response
then reads `ALLOW (severity 6.0, 3 checks)` with `risk_signals: []` — the caller
cannot see *what* was risky. The file-write branch handles this correctly.

Fix: use the file-write predicate for both, or record whenever
`risk_signal` is non-empty regardless of `allowed`.

### 2.2 `+++ /dev/null` mis-attributes added lines

```python
elif line.startswith("+++ ") and not line.startswith("+++ /dev/null"):
    current_file = line[4:].strip()
```
On a deleted-file header `current_file` is **not** reset, so any `+` lines that
follow are attributed to the *previous* file. Low impact (delete hunks rarely have
added lines) but it is a genuine parser bug.

### 2.3 Only `+` lines are content-vetted

`_extract_added_lines_by_file` extracts added lines only. Deleted lines, binary
files (`Binary files differ`) and rename-only changes contribute no content.
**Path-level checks still run** (so `../` escapes and `.git/hooks/` are caught),
but a secret introduced via a binary or a mode-change-only file would not be
content-scanned. Worth stating as a known limit rather than a defect.

### 2.4 `normalize_role_title` weakens the role contract

`SubagentSpec` correctly enforces the recovered "2–5 word job title" rule and
raises `ValueError`. But `normalize_role_title` silently coerces before that:
1 word → appends a suffix, >5 → truncates. Callers that normalise never see the
error, so the constraint becomes advisory at the entry point. Deliberate
convenience — but flag it, because the original treated an invalid role as a
hard validation failure.

### 2.5 Fail-open on empty input

```python
allowed = all(v.allowed for v in verdicts) if verdicts else True
```
No checks run → `allowed: True`. `checks_run: 0` does distinguish it, so a caller
that reads the field is fine; a caller that only reads `allowed` is not.

---

## 3. Coverage gap (the thing most likely to bite)

| | Original `jetski_local` | `autoplan` port |
|---|---|---|
| Tests touching this code | **49** | **4** (`test_jetski_evolution_phase2.py`) + 11 in adjacent suites |
| Mutation testing | **20/20 mutants killed** | none |
| Tool execution | recorded | recorded |

The port is what actually ships, and it has ~⅛ the test surface. **Not covered by
any test I could find:**

- `Board` — single-coordinator rule, `RateLimiter`, per-member read cursors
- `Trajectory.save`/`load` round-trip and `revert_preview`
- `decide_spawn` veto matrix (the 4 `WHEN_NOT_TO_SPAWN` cases) and `pinned_count`
- the `MAX_AGENTS` boundary (`128`)
- **`evaluate_diff_with_policy_guardian`'s risk-recording predicate** — which is
  exactly where defect 2.1 lives, so the bug is invisible to the suite
- `vet_repo_diff_file`'s `.git/hooks/` and `__diff__` branches

Recommendation: port my `test_jetski_local.py` matrix across and run a mutation
pass over `jetski_runtime.py`. Defect 2.1 would have been caught by a single
"approved-but-risky command must still appear in risk_signals" assertion.

---

## 4. Things I did not verify

- Whether **every** write path in `evolution_engine.py` (1,650 lines) is preceded
  by `guardian.check`. Five `guardian.check` sites were found (prompt, rule, mem,
  skill); I did not trace all writes end to end.
- `queue_api.py` — I verified the memory route returns **409** when
  `verdict.allowed` is false. Other routes were not audited.
- Runtime behaviour (no dynamic testing performed).

---

## 5. Recommended actions

1. **Fix 2.1** — unifying the risk-recording predicate is a one-line change and
   restores the audit trail.
2. **Fix 2.2** — reset `current_file` on `+++ /dev/null`.
3. **Add the 4 missing test groups** (Board, trajectory round-trip, `decide_spawn`
   matrix, `MAX_AGENTS` boundary) and one assertion for 2.1.
4. **Document 2.3** as a known limit of the diff vetter (binary/added-lines only).
5. **Decide on 2.4** — if the 2–5 word rule is a real constraint, drop
   `normalize_role_title` at the boundaries where it currently masks the error.
