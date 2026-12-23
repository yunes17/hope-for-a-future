# Hope for a Future · start here

## Working alongside another agent

Read [CONTRIBUTING.md](CONTRIBUTING.md) and check active issue ownership, open PRs and shared file reservations before edits. Work from develop in an isolated checkout. One owner per ticket. Never overwrite another agent’s work. When offline, report the intended reservation and avoid claiming it is recorded remotely. Release integration owns the shared changelog and status snapshot.

- For mechanics consult [generated state index](docs/simulation/VARIABLE_REGISTRY.md), [decision log](docs/development/DECISION_LOG.md) and the live manual. Use python tools/registry.py and python tools/check_agents.py before a PR.
- For writing consult [world](docs/narrative/WORLD_BIBLE.md), [characters](docs/narrative/CHARACTER_BIBLE.md), [timeline](docs/narrative/STORY_TIMELINE.md) and [writing rules](docs/narrative/WRITING_RULES.md). Resolve B6 before extending Nara’s role.
- End with base and head commits, files changed, tests actually run, known limits, dependent tickets and the next reproducible step. A task does not authorize changing visibility, merging, publishing or running additional agents.

**0.3.6** · Begin a reign, rule on access to Kes, then follow the paperwork through July and October. Assembly → View enacted laws includes every successful bill. The reserve target is 1,500M. New 032 spending that worsens a forecast under 900M is refused. Resume latest uses three checkpoints. Earlier 0.3.x saves are in the picker. Use 1–9 on visible replies, Enter for a single reply, arrows for conversation cards, G for the glossary, Esc for menu confirmation.

You are resuming an existing, playable Godot project. The new monarch of Varenna has just lost his mother. What the player does with the powers of a semi-constitutional Crown should matter both to the people around him and to the country. The current campaign covers 2050. The eventual aim is an open-ended reign.

## Restore context in five minutes

1. Read [Current state](docs/development/CURRENT_STATE.md) once. It names the release, what already works, open risks and the next recommended task. The user’s latest request sets the actual priority.
2. From the directory containing this file and `project.godot`, run `git status --short --branch`, `git log -3 --oneline --decorate` and `git diff --stat`. Inspect untracked and staged work too. If Git metadata is absent, use the release in `project.godot` and the file inventory. Preserve work you did not author.
3. Locate the relevant row in [the handoff](docs/development/HANDOFF.md). Read the matching part of [Game rules and engine](GAME_RULES_AND_ENGINE.md), the named implementation and the nearest test. Trace one existing decision from presentation through settlement and reload before extending it.
4. Check [known issues](docs/development/KNOWN_ISSUES.md) and [backlog](docs/development/BACKLOG.md). Reproduce the symptom or baseline with [the test plan](docs/development/TEST_PLAN.md). Run the full runner before changing a completed system. Record pre-existing failures separately.
5. If asked to “keep going”, take the first unfinished, achievable item. State what a player will notice and the smallest test that proves it. When evidence contradicts the handoff, confirm it in the executable and fix the handoff too. Do not regenerate this project from a design document.

**Authority.** Current user direction governs design. The source, executable tests and observed behaviour establish what ships. The manual describes those facts. Current state records what remains. [Design pillars](docs/vision/DESIGN_PILLARS.md) describe intent. The V4 specification, [archive](docs/archive/README.md) and old changelog entries are historical. Do not apply their 2027 schedules, “live” labels, constitutional limits or TODOs to 2050.

## 0.3.6 handoff

Start at [the new year test](tests/estate.gd). The live path begins with the switchboard. Tests calling start() directly enter the kitchen to preserve origin coverage. The visible Continue buttons use BRIDGES in court.gd to enter Kes and the piano scene before government business. Direct finish_chapter calls skip that transition. Check both the Ink branch and the visible route. No live 2027 or 0.2.x import links. Keep archived test fixtures separate. The December priority records intent without advancing the economic clock.

## Protect these decisions

- Original fictional setting, optimistic and difficult. One unitary state. The elected prime minister and Assembly retain independent powers. Royal decrees have real executive force. Keep royal and Assembly business separate by subject, especially defence and finance. Distinguish confidence, individual bills and household sentiment.
- The player chooses a name and reveals background through natural conversation. Introduce people by role, give them a reason to speak, connect changes of subject, let scenes breathe and bring choices back later. Preserve all 27 starting combinations. No personality picker, questionnaire, runtime generation or online dependency.
- Family is loyal at every relationship level. Disagreement and boundaries are welcome. An emergency justifies rescheduling. Do not penalise a king for saving people instead of keeping breakfast. Political betrayal can come from institutions outside the family.
- Explain the problem, evidence, lawful authority, beneficiaries, trade-offs and cost of waiting before a binding choice. Hide nonexistent proposals. Show real temporary blockers and remedies. Distinguish funding from completion. No surprise loss without warning and a plausible preventive choice.
- Keep a medium-depth economy. Prefer a complete causal chain to a new metric. Preserve peaceful alternatives, victory, defeat, prosperity, crash, civil war, coup and constitutional outcomes. Preserve parallel consequences. December is the current boundary. Do not promise playable future years.
- Maintain the navy and brass style, consistent typography, themed cards with arrow controls and reachable controls. The map opens reports. Keep invitations and proposal lists off it. For a new scene, identify speakers in Ink with the Speaker:: convention and supply a short reason for the meeting. Keep the January transfer list separate from Tal’s majority. Run tests/continuity.gd for winter fuel, ferry crew, the April hearing and the October document. Use the existing flags for correspondence and atlas markers. Run tests/cards.gd at 1920 × 1080 and the full suite. Preserve the earlier visual and writing feedback when changing layouts.

New 032 games start with eight authority and refill to their earned cap. Do not carry an older version’s partial recovery into a new reign. Distinguish a signed law from a currently active law. Read manual section 4 before changing sponsorship, one-time transfers or replacing a statute. Keep the Queen’s personal reminders authentic. The paper fish is the April family scene.

## Small-change rule

Before adding a variable, screen or mechanic, name the decision it improves, where players learn about it, what changes, when it resolves and how it is tested. If existing facts suffice, derive the result. For an unclear choice try changing sequence, writing or presentation first. No new dependencies, schema or simulation layers without a demonstrated need.

## Engineering and delivery

- Use Godot 4.8 standard, typed GDScript and prewritten Ink. New game enters [main.tscn](main.tscn) → [court.gd](court.gd) → [sim/crown.gd](sim/crown.gd). Use [royal view](ui/royal_view.gd) for the shared theme and [folios](ui/folio.gd) for pagination. The old game starts separately in archive/2027. Keep the 031 replay model on its historical math. Never apply an order on the live state to preview it. Keep domain logic usable without scenes. Keep display reads pure. Do not post cash or apply effects in UI callbacks.
- Use integer thousands of crowns. A single action posts once. A refused action does nothing. Keep IDs stable, old calibration code and data immutable, and valid saves loadable. Never rewrite an old receipt to pass replay. Keep schema 1 and the v0.1.0 fixtures untouched. Do not weaken warnings or bypass failing tests.
- Work on a focused branch off the actual active baseline, typically `develop`. Keep `main` releasable. Avoid unrelated churn. No remote, publishing, private saves, imported caches or generated user data in deliverables.
- Run `bash tools/test.sh` or `powershell -ExecutionPolicy Bypass -File tools/test.ps1` from the root. Include allowed, blocked, repeated and resumed paths when relevant. Verify a clean extraction before distributing. Separate headless results from visual playtests. See [test plan](docs/development/TEST_PLAN.md) for fast checks and the manual table refresh.
- Finish by replacing the current snapshot, recording history in [CHANGELOG.md](CHANGELOG.md), and updating the rule, risk and backlog entries changed by the patch. Use [the handoff checklist](docs/development/HANDOFF.md). State exactly what ran, what remains unverified, which saves work and the next useful step.
