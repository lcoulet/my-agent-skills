# Phase: Specs (profile: pipeline-specs, label: phase:specs)

Produce the PRD.

- Input: the phase issue (user request relayed by orchestrator) + repo.
- Output: commit `docs/prd.md` (goals, users, user stories, NFRs, open questions). English. Use ONLY `docs/LEXICON.md` terms; add unknown concepts to the lexicon first (lexicon skill).
- Cite file:line for anything you use. Unclear request → `needs:orchestrator` on the issue. Never message the user.
- Security check before returning (no secrets/internal info). Comment issue, close it.
