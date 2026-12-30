# Phase: QA (profile: pipeline-qa, label: phase:qa)

Execute the test plan AND the six quality gates. Run everything for real — never just read code.

## Local skills
- `quality-gate/` (from dev profile) — the six gates: build, tests, type-check, lint, coverage, audit
- `dogfood/` (from dev profile) — exploratory QA of the web app if applicable
- `codebase-inspection/` (from dev profile) — pygount metrics (LOC, ratios) for the report

## Classification
- The phase issue carries `<phase>-complexity: simple|medium|complex` set by the planner via the `classify-qa` skill. Read it FIRST and activate only the skills listed for that level in `skills/classify-qa/`.

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Input: implementation branch + docs/test-plan.md.
- Output: report on the issue — each gate + each test case with executed evidence. Verdict pass/fail.
- Unexecutable test = "not run", never a claimed pass. Failure → reproduction steps; max 2 fix cycles via impl, then `needs:orchestrator`. Never message the user.
