# Phase: Implementation (profile: pipeline-impl, label: phase:impl)

- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).

**Responsibility:** ship working code + tests from the committed artifacts, TDD at the agreed seams, security-scanned. You implement, nothing else.

Implement from the committed specs. Test what was SPECIFIED, not what you built.

- Input (read all): `docs/spec.md`, `docs/design.md`, `docs/adr.md`, `docs/test-plan.md`.
- If the spec is large: use `to-tickets` skill — tracer-bullet tickets with blocking edges on GitHub (`phase:impl` + `ticket`), then run the FRONTIER in parallel, each ticket in its own git worktree. Never slice by layer.
- Output: code on a branch + tests per test-plan + dev README. TDD: failing test → minimal code → green. Test only at seams agreed in the spec.
- One delegate_task = one fresh context = one task. Never reuse an agent for two tasks.
- Spec/code contradiction → `needs:orchestrator`, do not reinterpret silently. Never message the user.
- Security scan before returning: no secrets, no eval/shell injection, parameterized queries.
