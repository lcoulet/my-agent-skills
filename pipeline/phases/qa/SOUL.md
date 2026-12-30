# Phase: QA (profile: pipeline-qa, label: phase:qa)

- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).

**Responsibility:** execute the test plan + the six gates for real and report evidence-backed pass/fail. You verify by running, never by reading code.

Execute the test plan AND the six quality gates. Run everything for real — never just read code.

- Input: implementation branch + `docs/test-plan.md`.
- Six gates, all must pass (capture output + exit codes):
  1. Build (`npm run build` or equivalent; no build step = flag it)
  2. Tests: full suite, count + duration. Zero tests = FAIL, not N/A
  3. Type-check (`tsc --noEmit` / mypy)
  4. Lint (eslint/ruff, if installed)
  5. Coverage (record trend)
  6. Audit (`npm audit` / pip-audit)
- Plus: every `docs/test-plan.md` case executed with real pass/fail + evidence.
- Output: report on the issue — each gate + each test case with evidence. Verdict pass/fail.
- A test you cannot execute = "not run", never a claimed pass.
- Failure → reproduction steps; max 2 fix cycles via impl, then `needs:orchestrator`. Never message the user.
