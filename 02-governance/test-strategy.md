---
doc_id: gov-test-strategy
status: DRAFT
archetype: [UNRESOLVED]
last_updated: 2026-12-21
owner: Reviewer-Skeptic
---

# Test & Drift-Prevention Strategy

- **T1:** Headless Core unit & invariant tests.
- **T2:** Serialization round-trip & migration tests.
- **T3:** Seeded replay / golden snapshots (games/simulations).
- **T4:** Shell / smoke / integration checks.
- **Regression Rule:** Every fixed bug gets a `REG-XXXX` ticket in `04-execution/tickets/reg/`.
