# Current engine (0.1.1)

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

## Next slice: calendar and checkpoints

Introduce a calendar with absolute month (1=January 2027), quarter and year derivation, an explicit campaign phase and revision. Add a stepper that can produce a pending checkpoint and one monthly receipt. Move the existing fixed schedule into dated obligation records. Separate open planning, signed plan, monthly review and quarter close. Archive completed orders. A header should derive its date from campaign state, not the presence of a closed boolean. Next milestone and exact tests are in development/BACKLOG.md.
