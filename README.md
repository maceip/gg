# gg

**Goal: coordinated multi-swarm autonomous red teams.**

Swarms that take an engagement, divide it among themselves, keep one shared
model of the target so that any worker can die mid-task, check every finding
with a witness that did none of the work, and converge without an operator
driving each turn.

The build is underway. A public capability story would run ahead of the
authorizations it has to respect, so this README stays at the orchestration
level and says nothing about where the work currently stands.

## Orchestration direction

Both diagrams are from *Hackers solved agent memory first* (forthcoming).

### Where the other pentest projects are headed

The strongest autonomous pentest run to date converged on an org chart: one
expensive commander that decides but never touches a target, cheap workers
that do the typing and get recycled, a watchdog with no model keeping the
processes alive, and one shared floor of facts underneath. The shape is the
product — roles, hierarchy, and a survivor's memory.

![Sapper v2 org chart: watchdog and handover file over the commander, generals, soldiers, scouts and signalman, all writing to the board](docs/images/sapper-orgchart.svg)

That org chart works as long as the whole night fits in one context
window. The commander is the coordination: it rereads the folder, briefs
the panes, and its private notes are the only place that says who owns
what. One team, one brain, one folder — that is the shape, and the night
never asked it for more than that.

Multi-swarm asks it for more. Many swarms means many coordinators as
peers over one mission, and the shared folder gives peers nothing to
divide the mission with: no claims a second team could see, no lease
that hands work back when a holder dies, no fence to refuse the writer
everyone gave up on, no push — each brain rereads the folder on its own
clock. Coordination held in one context window does not compose across
context windows; a taller org chart grows the problem, not the
substrate.

The evolution is not a taller chart. It moves coordination itself onto
a substrate many peers can share safely: claims a second team can see,
leases that hand work back when the holder dies, fences that refuse the
stale writer, a log each brain reads from its own cursor, and a witness
above it all. That is the strategy Antigravity uses — its swarms
coordinate through one board, and anything past one team's size splits
into sub-orchestrators that recurse — and it is the strategy this
repository is built to test at engagement scale.

### Where this is headed

Here, that substrate is a three-layer stack, per mission and across
swarms:

- **Board, at the bottom** — an append-only log with per-worker cursors,
  exclusive leases with fencing numbers, and a fact graph of the target.
  Work survives the worker; whoever resumes gets the predecessor's state,
  and the worker given up for dead cannot overwrite its replacement.
- **Swarm, in the middle** — a coordinator per swarm, workers in a standing
  pool, and a verifier for every few, all reading the same board.
- **Gates, on top** — milestones with two gates each and a success auditor
  who did none of the work: nothing is reported that nobody checked.

The middle of it, in one scene — workers that hire their own helpers, a
kill that stays dead, defects posted back by a verifier woken by mention,
and a narrator under the board writing the engagement's overview:

![Antigravity swarm: a coordinator with an investigator and monitor beside it, workers each hiring helpers, a verifier posting defects, and a narrator under the board](docs/images/antigravity-swarm.svg)

Multi-swarm means this stacks horizontally too: one board per mission, many
swarms as labeled task groups on it, bounded spawn and budget rules, and
findings flowing between swarms as board facts rather than private notes.

## Layout

- `orchestrator/` — Go multi-agent and swarm orchestration runtime.
- `armory/` — authorization-aware MCP control plane over the pinned arsenal.
- `arsenal.lock.json` — pinned upstream URLs and commit SHAs for external
  arsenal repositories (not vendored here).
- `06-reports/` — research notes.
- `docs/` — diagrams and paper material.
