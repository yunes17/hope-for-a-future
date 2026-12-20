> Historical 2027 material. For the current 2050 game see CURRENT_STATE.md and ../architecture/CRISIS.md.

# 0.1.1.1 validation report
Godot 4.8 stable, Linux. tools/test.sh passed import and all three suites.
- Foundation: 80,567 checks, 0 failures; 16,384 order packages, 1,486 legal; frozen digest matches.
- Prologue: 27 unique reachable scenes; 1,555 checks, 0 failures; every edge exercised, rollback, short/full routes, real legacy effects, route and answer validation, save/reload.
- UI smoke: actual button signal use in opening and short route, full route scene viewport bounds, existing desk panels and exhaustive order combinations, 0 failures.
- Graphical Windows playtest, art and text pacing assessment, real owner save and export are not verified. No AI-driven narration.

# 0.1.1 validation report

Environment: Linux, Godot 4.8.stable.official.6b1d9928d. Verified with tools/test.sh.

| Check | Result |
|---|---|
| Frozen baseline import and existing smoke tests | Passed before modification |
| Independent headless foundation suite | 80,567 assertions, 0 failures |
| Baseline digest over 16,384 combinations | Exact match, 1,486 accepted |
| Nine labeled opening fixtures | Passed |
| Schema-1 synthetic draft/closed save round trips | Passed |
| Malformed/corrupt save rejection and preservation of existing state/file | Passed |
| Original scene tests and exhaustive combinations | Passed, 0 reported failures |
| Clean project import | Passed |
| Owner's actual desktop save | Not supplied; untested |
| Windows runner, graphical layout, hardware performance and export | Untested |

The full digest is 47c27f35a6a46dd9608e226945074ceca58d6e30e9ddbb8c803767ae69362f25. Inputs and results are frozen in tests/fixtures/q1_baseline.json. These checks show compatibility with the first-quarter prototype, not proof of the full simulation or gameplay enjoyment.
