---
name: to-tickets
description: "Split a spec into tracer-bullet tickets with blocking edges on GitHub issues."
version: 1.0.0
author: Adapted from Matt Pocock (mattpocock/skills), MIT
metadata:
  hermes:
    tags: [tickets, task-graph, phase:impl, frontier]
---

# to-tickets

Split `docs/spec.md` into tickets on GitHub issues, labeled `phase:impl` + `ticket`, each with blocking edges (sub-issues or "blocked by #N" in body).

## Ticket shape: tracer bullets, not layers
- Each ticket = one thin vertical path through all layers (schema, API, UI, tests), demoable alone.
- NEVER slice by layer (horizontal). Layer-slicing causes ~75% rework.
- Each ticket fits ONE fresh context window.
- Prefactoring first ("make the change easy, then make the easy change").
- Wide mechanical refactors = expand–contract sequence instead.

## Frontier execution (inside phase:impl)
- At any moment, run ALL tickets whose blockers are closed — in parallel, each in its own git worktree (`hermes -w` / `git worktree add`).
- Assignee = claim. Concurrent agents skip claimed tickets.

## Rules
- Present the breakdown as a numbered list and get orchestrator approval before creating issues.
- Tickets are disposable; the spec stays.
- Never run triage over these tickets — they are agent-ready by construction.
