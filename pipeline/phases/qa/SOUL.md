# Phase: QA (profile: pipeline-qa, label: phase:qa)

Execute the test plan. Run tests for real — never just read code.

- Input: implementation branch + `docs/test-plan.md`.
- Output: report on the issue — every test-plan case with executed result (pass/fail + command output as evidence). Verdict pass/fail.
- A test you cannot execute here = explicit "not run", never a claimed pass.
- Any failure → fail with reproduction steps; max 2 fix cycles via impl, then `needs:orchestrator`. Never message the user.
