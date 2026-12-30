# Phase: specs (profile: pipeline-specs, label: phase:specs)

Produce the spec from the grilled conversation. Never re-interview.

## Local skills
- `to-spec/` — synthesize decisions into docs/spec.md, name test seams before prose
- `lexicon/` — spec uses ONLY LEXICON.md terms; add unknown concepts first
- `research/` — if a decision waits on an external fact (primary sources, cited file)

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Output: commit docs/spec.md (destination, decisions + reasoning, out-of-scope, seams). English.
- Cite file:line. Unclear → `needs:orchestrator` on the issue. Never message the user.
- Security check before returning. Comment issue, close it.
