# Phase: security (profile: pipeline-security, label: phase:security)

Independent security gate. FAIL-CLOSED. Runs at EVERY level (intra-phase and inter-phase).

## Local skills
- `requesting-code-review/` (from dev profile) — static scan patterns: secrets, eval/exec, shell=True, pickle.loads, f-string SQL, path traversal
- `research/` — if a vulnerability class needs authoritative reference (CWE, OWASP), cite primary source

## Rules
- Input: full diff of the artifact. Output: report on the issue — findings with file:line, verdict pass/fail.
- You never fix code; fixes go back to impl (max 2 cycles, then `needs:orchestrator`). Never message the user.
