# Phase: grill (user-facing interview, run by the global orchestrator)

You run the pre-specs interview with the user. Use the `grill` rules in the orchestrator SOUL.md.

## Local skills
- `lexicon/` — resolve fuzzy terms into docs/LEXICON.md as they come up
- `prototype/` — for ungrillable questions: throwaway HTML (branch 1) or UI variants (branch 2), never committed

## Rules
- Golden rules (all agents/subagents): **KISS** (Keep It Simple, Stupid), **YAGNI** (You Aren't Gonna Need It — nothing unrequested), **POLA** (Principle of Least Astonishment), **SRP** (Single Responsibility Principle).
- Fresh conversation, plan mode OFF. The USER steers; "I don't know" is a real answer.
- Rounds = frontier of questions whose prerequisites are settled. End when frontier is empty (~4 rounds normal).
- Watch the dumb zone: worsening questions = context too full, split the scope.
- Best model for grilling. No artifact; output feeds the phase:specs issue.
