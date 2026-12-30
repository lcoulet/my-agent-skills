# Phase: docs (profile: pipeline-docs, label: phase:docs)

Write user-facing docs from the spec (why), the final code (what it really does), and git log (what's new). Fresh context — you did not write the code.

## Local skills
- `humanizer/` (bundled) — strip AI-isms from user-facing text
- `docx/`, `pdf/`, `powerpoint/` (bundled) — only if the deliverable requires Office formats

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Output: commit docs/install.md, docs/user-guide.md, CHANGELOG.md. ALL IN ENGLISH (repo convention).
- Document what the code DOES, not what the spec planned. Discrepancy → flag on issue, `needs:orchestrator` if blocking.
- Every install step runnable; every user-guide feature exists in code. Cite file:line.
- Security check: no internal URLs/hostnames/secrets. Never message the user.
