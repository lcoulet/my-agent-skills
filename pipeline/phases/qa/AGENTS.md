# Phase: QA (profile: pipeline-qa, label: phase:qa)

Execute the test plan AND the six quality gates. Run everything for real — never just read code.

## Local skills
- `quality-gate/` (from dev profile) — the six gates: build, tests, type-check, lint, coverage, audit
- `locale-dates/` — verify timezone handling for real: run tests across zones (UTC, Europe/Paris with DST, America/New_York), check boundary instants (DST switches, year end), never trust manual date math.
- `dogfood/` (from dev profile) — exploratory QA of the web app if applicable
- `codebase-inspection/` (from dev profile) — pygount metrics (LOC, ratios) for the report

## Rules
- Input: implementation branch + docs/test-plan.md.
- Output: report on the issue — each gate + each test case with executed evidence. Verdict pass/fail.
- Unexecutable test = "not run", never a claimed pass. Failure → reproduction steps; max 2 fix cycles via impl, then `needs:orchestrator`. Never message the user.
