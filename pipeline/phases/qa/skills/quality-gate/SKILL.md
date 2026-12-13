---
name: quality-gate
description: "Verify build, tests, type-check, coverage, audit pass."
version: 1.0.0
author: Hermes Agent
license: MIT
platforms: [linux, macos, windows]
metadata:
  hermes:
    tags: [quality, verification, testing, ci, gate, audit]
    related_skills: [test-driven-development, requesting-code-review]
---

# Quality Gate

Systematic verification pipeline run after every implementation phase (or any
feature/bugfix) before declaring it done. Six gates, all must pass.

**Core principle:** A phase is not done until every gate is green. "It builds on
my machine" is not a gate result — run the commands and capture the output.

## When to Use

- After every implementation phase in the workflow (specs, design, impl, gate)
- After any feature or bugfix before committing or merging
- Before merging a branch to main
- When the orchestrator needs a pass/fail decision to proceed

Skip for: documentation-only changes, pure config tweaks, when the user
explicitly says "skip quality gate".

## The Six Gates

### Gate 1 — Build

The project must build without errors.

```bash
npm run build 2>&1 | tail -20
```

Capture exit code. Non-zero = FAIL. Note bundle size for trend tracking.

If no build step exists yet, this gate is N/A (but flag it — a buildless
project should add one).

### Gate 2 — Tests Pass

All tests must pass. Capture the count.

```bash
npm test 2>&1 | tail -15
```

Non-zero exit code = FAIL. Record: test files, test count, duration.

If there are no tests, this is a FAIL — not N/A. A project with no tests has
no quality gate. The minimum is one test per domain module.

### Gate 3 — Type-Check

Static type checking must pass with zero errors.

```bash
npx tsc --noEmit 2>&1 | tail -20
```

Any error output = FAIL. If the project has no tsconfig (not TypeScript),
check for equivalent: mypy, golangci-lint, pyright, etc. If none
exists, this gate is N/A.

### Gate 4 — Test Coverage

Measure test coverage. Report the number and compare to the baseline.

```bash
npx vitest run --coverage 2>&1 | tail -30
```

If vitest coverage is not set up, use:

```bash
npx vitest run --coverage.enabled --coverage.provider=v8 2>&1 | tail -30
```

If the project uses a different test runner, adapt accordingly (pytest-cov,
go test -cover, etc.).

Rules:
- Coverage must not decrease from the previous measurement (regression)
- New code in domain/application layers should have >= 80% coverage
- Presentation/UI code (React components) is exempt from coverage threshold
  but should not decrease overall coverage
- If coverage tooling is not installed, this gate is N/A (but add "set up
  coverage" to TODO — it should not stay N/A forever)

Record: overall coverage %, per-file coverage for domain modules.

### Gate 5 — Code Audit

A structured audit of the diff for quality issues beyond security (which is
handled by the requesting-code-review skill). Check for:

Run against the current diff (staged or unstaged):

```bash
# Dead code: console.log, debugger, TODO/FIXME left behind
git diff --cached --name-only | xargs grep -lE 'console\.(log|debug|warn|error)\(' 2>/dev/null
git diff --cached --name-only | xargs grep -nE '\b(debugger|TODO|FIXME|HACK|XXX)\b' 2>/dev/null

# Commented-out code blocks (3+ consecutive comment lines)
git diff --cached | grep -E '^\+\s*//' | head -20

# TypeScript: any-casts that bypass type safety
git diff --cached | grep -E '^\+.*\bas\s+(any|unknown)\b' | head -20

# Empty catch blocks
git diff --cached | grep -B1 -A2 'catch\s*\(' | grep -E '^\+\s*\}\s*$' | head -10
```

For the full security review (secrets, injection, XSS), delegate to the
requesting-code-review skill — it has a dedicated static security scan +
independent reviewer subagent.

Audit FAIL conditions:
- Debug statements (console.log, debugger) in production code
- TODO/FIXME without an accompanying issue or deadline
- Commented-out code blocks (should be deleted, not commented)
- `as any` casts without a justifying comment
- Empty catch blocks that swallow errors silently

### Gate 6 — No Regressions

Compare test count and results against the baseline (before the change).

```bash
# Before the change (stash or checkout previous state if needed)
npm test 2>&1 | grep -E 'Tests\s+\d+\s+(passed|failed)'

# After the change
npm test 2>&1 | grep -E 'Tests\s+\d+\s+(passed|failed)'
```

Rules:
- Test count must not decrease (tests were not deleted)
- No previously-passing test now fails
- If tests were intentionally removed (e.g., feature removed), document why

If the project uses git, compare against the previous commit:

```bash
git stash
npm test 2>&1 | grep -E 'Tests\s+\d+'
git stash pop
```

## Running the Full Gate

Run all six gates in sequence. Collect results into a structured report:

```
QUALITY GATE REPORT
===================
Date: <ISO timestamp>
Branch: <git branch>
Commit: <git hash>

Gate 1 — Build:         PASS/FAIL/N/A  (<details>)
Gate 2 — Tests:         PASS/FAIL      (<N> tests, <duration>)
Gate 3 — Type-Check:    PASS/FAIL/N/A  (<details>)
Gate 4 — Coverage:      PASS/FAIL/N/A  (<%> overall, <%> domain)
Gate 5 — Code Audit:    PASS/FAIL      (<issues found>)
Gate 6 — No Regressions: PASS/FAIL      (<baseline vs current>)

OVERALL: PASS/FAIL

Issues (if any):
1. <gate> — <description>
2. <gate> — <description>
```

## On Failure

- Any gate FAIL = overall FAIL. Do not proceed to the next workflow phase.
- Report which gates failed and the specific issues.
- For build/test/type-check failures: fix immediately, re-run the gate.
- For code audit issues: fix or explicitly justify with a comment.
- For coverage regression: either add tests or justify the gap.
- For test regressions: restore or rewrite the deleted/failing tests.

The orchestrator should NOT delegate a fix to the same subagent that produced
the code. Use an independent fix agent (see requesting-code-review Step 7).

## Delegation

The quality gate can be delegated to a subagent:

```python
delegate_task(
    goal="""Run the full quality gate on the current branch. Execute all six
gates (build, tests, type-check, coverage, code audit, no regressions).
Report a structured PASS/FAIL report. Do not fix issues — only report them.""",
    context="""Project: MediaPlan
Repo: /home/loic/mediaplan
Test command: npm test
Build command: npm run build
Type-check: npx tsc --noEmit
Coverage: npx vitest run --coverage
Previous commit for regression baseline: <git hash>""",
    toolsets=["terminal"]
)
```

The subagent returns the structured report. The orchestrator decides whether
to proceed (all PASS) or dispatch fixes (any FAIL).

## Relationship to Other Skills

- **test-driven-development**: Ensures tests exist before code. Quality gate
  verifies those tests still pass after code changes.
- **requesting-code-review**: Handles the security review + independent reviewer.
  Quality gate Gate 5 (code audit) is complementary — it checks for dead code,
  TODOs, and quality issues, not security.
- **Dev Orchestrator workflow**: The quality gate is phase 6 in the workflow.
  Run it after implementation (phase 4) and code review (phase 5), before
  declaring the phase done.

## Pitfalls

- "It worked before" — previous green does not mean current green. Always
  run the gates fresh.
- Flaky tests — if a test passes and fails intermittently, flag it. Flaky
  tests are worse than no tests.
- Coverage gaming — high coverage with shallow assertions is not real
  coverage. Gate 5 (audit) should catch obvious shallow tests.
- Skipping gates to save time — a 30-second gate run saves a 30-minute
  debugging session. Never skip.
- N/A creep — if a gate is consistently N/A (no coverage tool, no type
  check), it should be set up. N/A is temporary, not permanent.
