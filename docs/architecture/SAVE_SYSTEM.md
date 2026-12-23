# Save and replay work

**0.3.6** · Begin a reign, rule on access to Kes, then follow the paperwork through July and October. Assembly → View enacted laws includes every successful bill. The reserve target is 1,500M. New 032 spending that worsens a forecast under 900M is refused. Resume latest uses three checkpoints. Earlier 0.3.x saves are in the picker. Use 1–9 on visible replies, Enter for a single reply, arrows for conversation cards, G for the glossary, Esc for menu confirmation.

Read [manual section 11](../../GAME_RULES_AND_ENGINE.md) for the slot names and compatibility contract. The active slot is Crown.SLOT, and court.menu lists imports. Keep release, schema, calibration and politics versions distinct.

1. Reproduce with a disposable path. Identify whether the problem is missing menu discovery, a failed temporary write, read_save returning an empty dictionary or an incorrect resume scene. Never replace active state until validation succeeds.
2. Inspect turn, offset, months, pending, ledger and econ.first before blaming a numeric mismatch. Verify the first divergent month, its signed policy dates, special payments and quarter-close report.
3. Financial changes require an immutable copy of the previous equations and every table they use, an explicit new calibration for new play, and replay tests for both. Adding a purely optional new ID may leave existing receipts unchanged. Demonstrate it with an original fixture.
4. Compare after resaving. Confirm an old file remains untouched, interrupted calls restart at the prompt and the next valid action survives. Never relax validation solely to make one save pass.

Fixtures are under tests/fixtures. The original 2027 loader is io/legacy_save.gd. Historical information is preserved under docs/archive.

## 032 calibration and release 0.3.6

The manual slot is user://hope036.json. The 0.3.3 and 0.3.2 slots hope033.json and hope032.json remain importable. The new transfer_list beat is inside the study audience. Loading that audience starts at study. The presentation cards and status changes are transient. Its automatic companion adds .auto. Resume at audience entry, at the monthly interruption or on the December board. Ignore the serialized scene marker after entering it. The 031 fixture is from the prior tag after Notes, Sell, Port and Grid, a Q2 repurchase and the July posting. The August balance is 2,569.945M. Test with tests/clarity.gd.

The player menu now offers only 0.3.x imports, including hope035.json and hope034.json. The 2027 scenario and older snapshots remain historical test materials. The 2050 campaign can store the prospective 2051 agenda. It cannot advance past December.

A validated temporary write precedes rotation. .auto.1 is the previous good checkpoint and .auto.2 its predecessor. Corrupt entries are skipped on automatic recovery. Choosing an older campaign retains its calibration. The annual cash gate is an eligibility rule, not a replay coefficient. No receipt is rewritten.
