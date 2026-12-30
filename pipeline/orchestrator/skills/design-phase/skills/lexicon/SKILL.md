---
name: lexicon
description: "Maintain docs/LEXICON.md: canonical terms, one per concept, updated inline during grilling and specs."
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [lexicon, terminology, glossary, specs, grilling]
---

# Lexicon

Maintain `docs/LEXICON.md` — the single source of truth for domain terms.
One canonical term per concept. No synonyms, no overloaded words.

## Format (one entry per term)

```markdown
### Slot
- **Meaning:** one bookable time window offered by a mediator.
- **Not:** Reservation (a Slot actually booked), Offer (proposed but not scheduled).
- **Edge cases:** a Slot can be partially filled; cancellation affects the Slot, not the whole day.
```

## Rules
- Update INLINE when a term is resolved during grilling — never batch.
- When the user uses a fuzzy term, propose the canonical one: "You said 'créneau' — do you mean Slot or Reservation?"
- Cross-reference code identifiers and docs against the lexicon; surface contradictions, don't silently fix.
- If a term changes meaning, keep a one-line "was:" note with the date. Never silently redefine.
- Every PRD (phase:specs) must use lexicon terms only; unknown concepts get added to the lexicon first, then used.
- Lexicon is English (repo convention). User-facing UI terms may carry their French label in parentheses on first use.
