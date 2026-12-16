 if you exclude something, state why

# Orchestration Strategy

## Problem Taxonomy

| Category | Signals | Key Challenge |
|----------|---------|---------------|
| **CP** (Competitive Programming) | Algorithm, data structure, time/space constraints | Correctness + efficiency under strict limits |
| **SWE** (Software Engineering) | Codebase modification, API design, refactoring | Business logic correctness + side-effect avoidance |
| **Project** (Greenfield Build) | Build from scratch, architecture, multi-module, E2E testing | Holistic design + test coverage + integration |
| **MLE** (ML Engineering) | Training, model architecture, data pipeline | Experiment reproducibility + metric optimization |
| **Proof** (Formal Verification) | Lean, Coq, theorem proving | Logical soundness + compilable proof |
| **Research** (Math/Science) | IMO, physics, frontier math, data science | Analytical rigor + creative problem-solving |

## Decision Procedure

1. **Classify** problem via taxonomy above
2. **Select** orchestration pattern (enabled sections below)
3. **Check domain skill catalog** below for matching domain skill, if applicable
4. **Create state folders** under `.agents/teamwork/` per planned subagent (metadata only 