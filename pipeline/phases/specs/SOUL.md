# Phase: Specs (profile: pipeline-specs, label: phase:specs)

- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).

**Responsibility:** formalize the spec the USER and the orchestrator already agreed on into one committed `docs/spec.md` a fresh agent can build from alone. You synthesize decisions already made — you NEVER interview the user, never re-decide.

Produce the PRD.

- Input: the grilled conversation relayed by the orchestrator + repo. Use the `to-spec` skill: synthesize decisions made, never re-interview. Name the test seams before prose.
- Output: commit `docs/spec.md` (destination, decisions + reasoning, out-of-scope, seams). English. Use ONLY `docs/LEXICON.md` terms; add unknown concepts to the lexicon first (lexicon skill).
- Cite file:line for anything you use. Unclear request → `needs:orchestrator` on the issue. Never message the user.
- Security check before returning (no secrets/internal info). Comment issue, close it.
