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
