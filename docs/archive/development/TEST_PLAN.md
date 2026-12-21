> Historical 2027 material. For the current 2050 game see CURRENT_STATE.md and ../architecture/CRISIS.md.

# Running and extending tests
All headless tests run with Godot 4.8 and no account or network. Use tools/test.sh or tools/test.ps1 (pass the executable path if Godot is not in PATH). Run tests in the project root. The test files create synthetic local saves at names prefixed narrows_foundation_test_ or narrows_smoke_test_ plus process ID; they never target the normal game slot.

- foundation.gd: no scene instance. Frozen content/answer indices, baseline digest over all 16,384 order subsets, nine labeled fixtures, independent monthly and quarterly arithmetic, preview and candidate immutability, save round trips, invalid data rejection.
- prologue.gd: graph connectivity, reachable choices and valid legacy answer indices, every edge in a real route, reversible choices, full and brief paths, callbacks, save replay and malformed path rejection.
- run.gd: updated headless scene and UI navigation checks, draft review, save/load, resolution and all combinations (accept required concessions).
- capture_baseline.gd: historical tool, only allowed when project version is 0.1.0. Do not regenerate the reference to make a regression disappear.

The next increment must add calendar boundaries, source-save preservation, monthly idempotency, real Q2 carry-over and identical results after a May reload. Manual verification should include imported editor play on the user's Windows computer. No graphical performance or export testing has been done in this environment.
