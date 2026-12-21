# Save and replay work

Read [manual section 11](../../GAME_RULES_AND_ENGINE.md) for the slot names and compatibility contract. The active slot is Crown.SLOT, and court.menu lists imports. Keep release, schema, calibration and politics versions distinct.

1. Reproduce with a disposable path. Identify whether the problem is missing menu discovery, a failed temporary write, read_save returning an empty dictionary or an incorrect resume scene. Never replace active state until validation succeeds.
2. Inspect turn, offset, months, pending, ledger and econ.first before blaming a numeric mismatch. Verify the first divergent month, its signed policy dates, special payments and quarter-close report.
3. Financial changes require an immutable copy of the previous equations and every table they use, an explicit new calibration for new play, and replay tests for both. Adding a purely optional new ID may leave existing receipts unchanged. Demonstrate it with an original fixture.
4. Compare after resaving. Confirm an old file remains untouched, interrupted calls restart at the prompt and the next valid action survives. Never relax validation solely to make one save pass.

Fixtures are under tests/fixtures. The original 2027 loader is io/legacy_save.gd. Historical information is preserved under docs/archive.
