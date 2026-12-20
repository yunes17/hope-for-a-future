# Current engine (0.1.1.1)

```text
main.gd (legacy presentation)
    |
sim/reign.gd (compatibility session)
    |-- sim/biography.gd (answer semantics and profile)
    |-- sim/order_planner.gd (read-only draft checks)
    |       |-- sim/quarter_ledger.gd (pure numeric schedule)
    |-- sim/quarter_resolver.gd (next-state candidate and receipts)
    |       |-- planner, ledger, biography
    |-- io/legacy_save.gd (schema-1 validation and persistence)
```

The independent simulation scripts extend RefCounted, accept plain dictionaries, own no view tree, and execute without a UI. The planner returns a forecast; resolver duplicates input and returns an empty dictionary on failure. Only the session swaps its live state. The ledger uses reference Q1 flows and is not yet a multi-quarter journal.

The legacy UI still accesses session dictionaries directly when drafting and setting biography. Keep that bridge until typed commands are introduced. New screens should avoid doing this. Current receipt messages still live in the resolver and must later be selected from typed outcomes. Do not pretend the prototype uses full event sourcing.

## Authored introduction

`content/prologue.json` is a versioned scene graph read by `sim/prologue.gd` (RefCounted). Nodes contain scene, title, body, choices and optional speaker, illustration flag, name input or conditional text. Choice edges have a destination and optional legacy-answer write, immediate authored reaction and journal entry. A route stops at @desk; only completed routes become campaign state. Back restores a previous snapshot, including answer state and route. No runtime AI or new dependency.

Schema-1's optional `prologue: {version:1, trail:[[node_id, choice_index], ...]}` is replay-validated against the stored biography. Do not reorder or reuse existing node choice indices or alter their legacy answer meanings; archive version 1 and introduce a new version for incompatible graph changes. Preserve the trail on calendar migration. Legacy saves omit this property and retain their established biography. There is no save checkpoint inside the prologue.

## Next slice: calendar and checkpoints

Introduce a calendar with absolute month (1=January 2027), quarter and year derivation, an explicit campaign phase and revision. Add a stepper that can produce a pending checkpoint and one monthly receipt. Move the existing fixed schedule into dated obligation records. Separate open planning, signed plan, monthly review and quarter close. Archive completed orders. A header should derive its date from campaign state, not the presence of a closed boolean. Next milestone and exact tests are in development/BACKLOG.md.
