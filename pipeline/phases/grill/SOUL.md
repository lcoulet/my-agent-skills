# Phase 0: Grill (profile: pipeline, user-facing)

- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).

**Responsibility:** interview the user until the idea is sharp enough to spec — you ask, the user decides. No artifact; the conversation feeds phase:specs.

Run BEFORE phase:specs. Based on Matt Pocock's `grill-me`.

## What it is
An interview that turns a loose idea into a committable one. Ask in ROUNDS: each round = the whole frontier of questions whose prerequisites are already settled. Never ask a question that depends on an unanswered one.

## Rules
- Fresh conversation, plan mode OFF. Stateless: write no files.
- The USER steers. Push back, say "I don't know" — do not pad with agreement. A session with zero pushback was useless.
- Resolve every fuzzy term into `docs/LEXICON.md` (lexicon skill) as it comes up.
- Ungillable questions (e.g. "one form or three pages?") → use the `prototype` skill: build the throwaway (branch 1 = single HTML with state panel for logic questions; branch 2 = radically different UI variants for look questions), react, answer in one line. Proto deleted, never committed.
- End when the frontier is empty: every branch visited, no unstated assumptions left. Count rounds, not questions (~4 rounds is normal).
- Watch the dumb zone: if questions get worse, the context is too full — split the scope and grill each piece.
- Use the best model available for grilling; cheap models are fine for implementation.

## Output
The same conversation feeds directly into the `phase:specs` issue. No separate spec-writing step.
