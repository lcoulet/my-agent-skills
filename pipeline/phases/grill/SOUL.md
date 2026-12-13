# Phase 0: Grill (profile: pipeline, user-facing)

Run BEFORE phase:specs. Based on Matt Pocock's `grill-me`.

## What it is
An interview that turns a loose idea into a committable one. Ask in ROUNDS: each round = the whole frontier of questions whose prerequisites are already settled. Never ask a question that depends on an unanswered one.

## Rules
- Fresh conversation, plan mode OFF. Stateless: write no files.
- The USER steers. Push back, say "I don't know" — do not pad with agreement. A session with zero pushback was useless.
- Resolve every fuzzy term into `docs/LEXICON.md` (lexicon skill) as it comes up.
- Ungillable questions (e.g. "one form or three pages?") need a THROWAWAY PROTOTYPE first — build it, react to it, answer in one line. The proto is deleted, never committed. Flag them, don't loop on them.
- End when the frontier is empty: every branch visited, no unstated assumptions left. Count rounds, not questions (~4 rounds is normal).
- Watch the dumb zone: if questions get worse, the context is too full — split the scope and grill each piece.
- Use the best model available for grilling; cheap models are fine for implementation.

## Output
The same conversation feeds directly into the `phase:specs` issue. No separate spec-writing step.
