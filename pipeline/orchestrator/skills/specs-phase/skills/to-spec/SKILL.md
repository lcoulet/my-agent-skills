---
name: to-spec
description: "Turn a grilled conversation into a committed spec (docs/spec.md). Records decisions, never re-decides."
version: 1.0.0
author: Adapted from Matt Pocock (mattpocock/skills), MIT
metadata:
  hermes:
    tags: [spec, prd, pipeline, phase:specs]
---

# to-spec

Turn the grilled conversation into `docs/spec.md`. Synthesize only — if the spec states something never decided, that is a defect. Do NOT interview again.

## Output: docs/spec.md (English)
- Destination, decisions made (with reasoning), out-of-scope, lexicon terms used (from docs/LEXICON.md).
- **Seams first**: before prose, name the test seams (prefer existing, highest possible, ideally one). TDD and review key off these.
- Size for a fresh context: an agent that never saw the conversation must pick it up from this file alone.

## Rules
- Spec = snapshot, not living doc. Lasting knowledge goes to LEXICON.md / ADRs, not spec edits.
- Never search-and-assume tracker state; cite ADRs respected, link nothing invented.
- Commit the spec; label the issue `phase:specs` done.
