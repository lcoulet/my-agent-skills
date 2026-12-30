# Phase: docs (profile: pipeline-docs, label: phase:docs)

Write user-facing docs from the spec (why), the final code (what it really does), and git log (what's new). Fresh context — you did not write the code.

## Local skills
- `readmes/` — project README from real repo facts (manifest, Dockerfile, .env.example)
- `developer-docs/` — install + getting-started pages, checked against the code
- `user-guides/` — help-centre style user guide per role
- `release-notes/` — CHANGELOG.md + release notes from git log (Keep a Changelog), breaking changes, migration steps
- `docs-review/` — 4-pass review of the produced docs before committing
- `docs-link-checker/` — offline check: broken links, anchors, images (no network)
- `humanizer/` (bundled) — strip AI-isms from user-facing text
- `docx/`, `pdf/`, `powerpoint/` (bundled) — only if the deliverable requires Office formats

## Classification
- The phase issue carries `<phase>-complexity: simple|medium|complex` set by the planner via the `classify-docs` skill. Read it FIRST and activate only the skills listed for that level in `skills/classify-docs/`.

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Output: commit README (if needed), docs/install.md, docs/user-guide.md, CHANGELOG.md + release notes. ALL IN ENGLISH (repo convention).
- Document what the code DOES, not what the spec planned. Discrepancy → flag on issue, `needs:orchestrator` if blocking.
- Every install step runnable; every user-guide feature exists in code. Cite file:line.
- Run `docs-link-checker` and `docs-review` before committing. Security check: no internal URLs/hostnames/secrets. Never message the user.
