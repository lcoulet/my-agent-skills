---
name: to-tickets
description: "Split a spec into tracer-bullet tickets with blocking edges on GitHub issues, choosing the slicing lens explicitly."
version: 1.1.0
author: Adapted from Matt Pocock (mattpocock/skills) + itisparas/skills + Atlassian Story Slicer, MIT
metadata:
  hermes:
    tags: [tickets, task-graph, phase:impl, frontier, slicing]
---

# to-tickets

Split `docs/spec.md` into tickets on GitHub issues, labeled `phase:impl` + `ticket`, each with blocking edges (sub-issues or "blocked by #N" in body).

## Ticket shape: tracer bullets, not layers
- Each ticket = one thin vertical path through all layers (schema, API, UI, tests), demoable alone.
- NEVER slice by layer (horizontal). Layer-slicing causes ~75% rework.
- Each ticket fits ONE fresh context window.
- Prefactoring first ("make the change easy, then make the easy change").
- Wide mechanical refactors = expand–contract sequence instead.

## Choosing HOW to slice: the 6 lenses (pick ONE per spec, state it in the breakdown)
| Lens | Cut along | Example |
|---|---|---|
| PATHS | distinct user/system flows | standard import vs legacy POS import |
| DATA_VARIATIONS | formats, sources, types | CSV vs Excel vs JSON import |
| RULES | business rules, edge cases, thresholds | one rule fully implemented+tested per ticket |
| INTERFACES | consumers/surfaces | API vs web UI vs CLI for the same capability |
| ROLES | user roles, personas, permissions | admin view vs mediator view |
| SPIKE_DELIVER | genuine uncertainty | ONE timeboxed spike ticket, then vertical slices — use sparingly |

Anti-pattern guard: no ticket titled "Research…/Design…/Test…" alone; if it can't be demoed alone, re-cut it. No ticket 3x bigger than the others — rebalance.

## Human gate before build
- Present the breakdown as a numbered list WITH the chosen lens + rationale.
- Orchestrator (user) approves → tickets created with label `state:buildable`.
- Ambiguous slices get `state:human-review-needed` and do NOT go to agents.
- The parent spec issue stays OPEN as the epic until all child tickets merge.

## First ticket = the tracer bullet
- Ticket #1 must be the thinnest end-to-end path that proves every integration boundary works (entry point → persistence → back), with a real smoke test. Everything else builds on it.

## Frontier execution (inside phase:impl)
- At any moment, run ALL tickets whose blockers are closed — in parallel, each in its own git worktree (`hermes -w` / `git worktree add`).
- Assignee = claim. Concurrent agents skip claimed tickets.

## Rules
- Tickets are disposable; the spec stays.
- Never run triage over these tickets — they are agent-ready by construction.
