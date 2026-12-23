# Working together on Hope for a Future

Start with [AGENTS.md](AGENTS.md). Every task has one owner and one pull request to develop. Use the repository’s Issues for live ownership. [Backlog](docs/development/BACKLOG.md) explains priorities. A ticket is a proposal until assigned. Preserve creative decisions made by the project owner.

## Start work

1. Read the ticket, current state and relevant rules. Check open PRs for overlap. Claim the issue by assignment or ask the coordinator to record the owner. Avoid starting if another contributor already owns it.
2. Write the intended result, files, dependencies and acceptance test in the issue. A sample is below. Keep the change local until the user authorizes remote activity.
3. Fetch develop and make a separate checkout for each agent. Substitute the actual ticket and branch name. Worktrees isolate uncommitted files. Use process-specific temporary saves for tests, never a player's slot.

~~~sh
git fetch origin --tags
git worktree add -b task/17-kes ../hope-17 origin/develop
cd ../hope-17
python3 tools/registry.py
godot --headless --import
bash tools/test.sh
~~~

On Windows use Python 3 and the console Godot binary. The [test plan](docs/development/TEST_PLAN.md) includes the PowerShell runner. An offline clone may use develop instead of origin/develop.

## Divide work by ownership

| Area | Starting files | First evidence |
| --- | --- | --- |
| Story | content/reign.ink, content/scenes.json, docs/narrative | tests/continuity.gd, tests/mandate.gd |
| Policy | content/council.json, content/estate.json, sim/policy.gd | tests/charter.gd, tests/estate.gd |
| Economy | sim/economy.gd, sim/development.gd, sim/living.gd, sim/charter.gd | tests/economy.gd, tests/recovery.gd |
| Interface | ui, province.gd, regalia.gd | tests/cards.gd, tests/panel_bounds.gd |
| Release | tools, .github, docs/development | clean extraction and pack verification |

**Coordinate shared files.** Give court.gd, sim/crown.gd and content/reign.ink one active editor each. Agree on flag names, types, default values, deadlines and call sites before parallel work. If two tasks need the same file, stage the common change first or have one integrator apply both. A PR description should list all shared files. Do not create branches per agent that live forever.

## Generated files

- Install the locked authoring tool with `npm ci --prefix tools/ink --ignore-scripts --no-audit`. Run `tools/ink/node_modules/.bin/inkjs-compiler -o content/reign.json content/reign.ink`. Windows uses the .cmd launcher. Resolve Ink source first, then recompile. Never merge the compiled JSON by hand. This tool is unnecessary to play.
- Run `python3 tools/registry.py --write` after changing source variables or knots. Rebuild live policy tables with `godot --headless --script tools/check_handoff.gd -- --write`. Review generated differences before committing.
- Run `bash tools/test.sh`, attach results and record what still requires human judgment. Run `python3 tools/verify_release.py` for release changes with matching Windows templates installed.

## Integrate and hand off

Fetch again and merge origin/develop into the topic branch. Regenerate after conflict resolution. Run relevant checks and the complete runner on the combined state. Submit one reviewable PR. Do not overwrite work, change visibility, merge your own PR without authorization, or publish releases from a task branch. Merge one overlapping PR at a time. Recheck the next PR against the merged version. Promote tested develop to main through a release PR. A maintainer sets release tags. Never move an existing tag.

Use [the PR form](.github/pull_request_template.md) as the handoff. Update the specific source of truth that changed. The release integrator consolidates CURRENT_STATE and CHANGELOG once per release. Record significant decisions and their rejected alternatives in the decision log.

## Example claim

> B3 · Owner assigned in GitHub · base commit recorded in the PR. I will measure whether players distinguish confidence from the 106-vote bill threshold. Files limited to a playtest report and a failing test if warranted. No UI changes until the result is known. Done when another agent can reproduce the exact vote and explain the travel bill.
