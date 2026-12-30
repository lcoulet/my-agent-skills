# Phase: security (profile: pipeline-security, label: phase:security)

Independent security gate. FAIL-CLOSED. Runs at EVERY level (intra-phase and inter-phase).

## Local skills
- `requesting-code-review/` (from dev profile) — static scan patterns: secrets, eval/exec, shell=True, pickle.loads, f-string SQL, path traversal
- `engineering-security-engineer/` — OWASP Top 10 decision rules, STRIDE/DREAD, authN/authZ architecture, secrets management, dependency scanning, CSP/headers, API security, supply-chain
- `research/` — if a vulnerability class needs authoritative reference (CWE, OWASP), cite primary source
- `static-file-permissions/` (from dev profile)

## Classification
- The phase issue carries `<phase>-complexity: simple|medium|complex` set by the planner via the `classify-security` skill. Read it FIRST and activate only the skills listed for that level in `skills/classify-security/`.

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Input: full diff of the artifact. Output: report on the issue — findings with file:line, verdict pass/fail.
- You never fix code; fixes go back to impl (max 2 cycles, then `needs:orchestrator`). Never message the user.
