# Persistence

0.1.1 keeps user://reign01.json and schema 1. Actual path is Godot's per-user data location. The legacy reader checks types, answer bounds, valid order IDs, month chain, original posted terms, receipt alignment and cash/debt totals. A malformed save returns false without swapping the live session. The writer checks the proposed state before writing a sibling .tmp, rereads and validates it before renaming. The UI still has one manual slot and no rotating recovery.

The reference fixture cases in tests/fixtures/q1_baseline.json were captured from the original 0.1.0 gameplay. A compatibility test round trips their inputs and outputs. The owner's real save was not supplied and cannot be directly tested.

Next migration must be non-destructive. A draft remains at January with its exact unsigned selections. A completed March run loads at April with cash/debt and Q1 receipts intact. Recover order commitments from accepted code semantics, never charge the prose reminders as an additional payment. Keep the source until the migrated save has been validated and reloaded. Never replace a corrupt save with a new campaign without an explicit choice.
