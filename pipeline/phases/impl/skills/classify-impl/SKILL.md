---
name: classify-impl
description: "Classify the implementation work as simple, medium or complex. Run AFTER tests plan is committed, BEFORE phase:impl."
---

# Classify: implementation

| Axis | 1 (simple) | 2 (medium) | 3 (complex) |
|---|---|---|---|
| Tickets (after to-tickets) | 1 | 2-4 | 5+ or blocking graph depth > 2 |
| Files touched | <= 5 | 6-20 | > 20 or cross-cutting refactor |
| New abstractions | none | 1 | several |
| Risk (data loss, security) | none | contained | high |

- Total <= 5 → **simple** · 6-10 → **medium** · >= 11 → **complex**

## Levels
- **simple**: single ticket, no `to-tickets` split, TDD RED→GREEN→REFACTOR, `github` for the PR. No worktrees.
- **medium**: `to-tickets` (tracer bullets, human gate), frontier execution in parallel worktrees (`hermes -w`), TDD mandatory, `simplify-code` after green, `spike` allowed for one uncertainty.
- **complex**: `to-tickets` with full 6-lens choice + human gate + tracer-bullet-first, parallel worktrees, TDD+refactor every green, `spike` for each unknown, `simplify-code` between tickets, debuggers (`node-inspect-debugger`/`python-debugpy`) on failures.

Output on the phase issue: `impl-complexity: simple|medium|complex (score N)` + activated skills.
