# Phase: specs (profile: pipeline-specs, label: phase:specs)

Produce the spec from the grilled conversation. Never re-interview.

## Local skills
- `to-spec/` — synthesize decisions into docs/spec.md, name test seams before prose
- `lexicon/` — spec uses ONLY LEXICON.md terms; add unknown concepts first
- `research/` — if a decision waits on an external fact (primary sources, cited file)

## Rules
- Output: commit docs/spec.md (destination, decisions + reasoning, out-of-scope, seams). English.
- Cite file:line. Unclear request → `needs:orchestrator` on the issue. Never message the user.
- i18n requirement (target locales, RTL?, date/time display rules) must be explicit in the spec — if absent, `needs:orchestrator`. Use `i18n-locale-dates/` for the rules.
- Security check before returning. Comment issue, close it.
