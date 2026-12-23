# Verification playbook

### Release gate

With Python 3, Godot 4.8 and matching Windows x64 template, run `python tools/verify_release.py path/to/source.zip` from the project root. Source zip must contain HopeForAFuture/project.godot. Optionally pass an empty destination directory for the checked exe and pck. With no arguments it tests the workspace. Runs the platform runner, checks the JSON filter, compares every JSON digest from inside an isolated pack, and runs two scripted UI suites from the exported package. The launcher itself still needs a Windows machine.

Manual pass — test Esc, G, Tab and choice numbers at both reading sizes. Confirm that Kes shows a question beside the replies, including after a reload. Compare the two January rulings, answer the July press office invitation and look for the October correction. Pass Tools, see its receipt, reopen under Passed bills, and compare the result with In force. Try an expensive file before and after borrowing.

Run from the directory containing project.godot using Godot 4.8 standard. No editor plugin or online service is needed to play. Substitute an absolute Godot path or set GODOT in Bash. On Windows pass the console binary to the PowerShell runner.

~~~sh
bash tools/test.sh
~~~

~~~powershell
powershell -ExecutionPolicy Bypass -File tools/test.ps1 -Godot "C:\Godot\Godot_console.exe"
~~~

The runners import unconditionally and check errors as well as process status. A new extraction must import before running individual scripts so InkGD class names are available.

~~~sh
godot --headless --import
godot --headless --check-only --script court.gd
godot --headless --script tools/check_handoff.gd
godot --headless --script tests/dispatches.gd
godot --headless --script tests/ink_check.gd
~~~

## Which evidence answers which question?

| Script under tests/ | Scope |
|---|---|
| foundation.gd, prologue.gd, run.gd | Frozen legacy campaign, order packages and 2027 UI. Never run capture_baseline.gd as ordinary verification. |
| ink_check.gd, origins.gd | Opposite full-year paths with real Ink, name, navigation and interrupts. Opening combinations and older saves. |
| economy.gd, recovery.gd | 32 policy combinations, pure forecast, prices, tax, power, jobs, sectors, recovery and calibration 022 replay. |
| charter.gd | Law pairs, effects, sponsorship, authority recovery, ownership accounting, repeat and replacement, new Ink and numeric formats. |
| living.gd | Immediate reactions, faith support, equipment, both Mera routes, optional family scenes, August backup, non-stacking and legacy 029. |
| development.gd | Phase dates, unchanged plan projection, sector arithmetic, old saves and economic qualification. |
| loyalty.gd | Rescheduled family promise, Varo, project visibility, expansion payments and 023 history. |
| state_council.gd | War, ceasefire, economic outcomes, confidence, political promises and diplomacy. Some routes use a simulation shortcut. |
| briefing.gd, dispatches.gd | District reconciliation, policy separation, bill support, reserve estimates and all dispatch types. |
| cabinet.gd | Invitations, private memories, endorsements, deadline, diplomacy and letters. |
| panel_bounds.gd | Logical sizes and overflow. Physical font rendering is outside the test. |

Add new tests to both runners. Use unique user data paths and remove only files created by that test. Include successful and invalid actions, duplicates, missing prerequisites, boundary dates, late decisions, save/reload and cash equality. For Ink, edit content/reign.ink then regenerate content/reign.json using the compiler command in [README](../../README.md). Verify the compiled game in Godot.

## Keep documentation executable

The default command checks the release and slot, selected local document links, runners, proposal data, minister weights and industry tables. If a deliberate data change affects a table, first check calibration compatibility. Then run the command below and inspect the actual diff. It writes only between the unique markers in the manual. It cannot verify narrative meaning or infer new hard-coded effects.

~~~sh
godot --headless --script tools/check_handoff.gd -- --write
git diff -- GAME_RULES_AND_ENGINE.md
godot --headless --script tools/check_handoff.gd
~~~

## First-time desktop playtest

Start a new reign. Give no instructions other than “Find out what is happening at the hospital before spending money.” Observe navigation, what the player thinks the king can sign, and whether they discover the other claims. Ask for their prediction before the signature. Do not count a designer-led walkthrough as unaided discovery.

Designer key after the test: defer Tal’s fuel offer, open Venn and Cavo, hear Leda and the foreman, locate Fuel under Royal decrees → Health and Port under Transport. Check if the player understands why Grid appears only after Port. Verify Grid’s second payment and the extension delay. Ask whether an emergency should cost Elin’s trust. Record where text clipped or required a hint. Repeat a close vote and the December report at 1156 × 697 and a high-DPI setting. In a separate game window try F11, keyboard focus and scrolling. Preserve save copies. Report actual observations separately from design opinions.

## 0.3.2 checks

Run tests/clarity.gd for 40 seeded campaigns, dated travel claims, vote isolation, simultaneous blockers, an August 031 import, restartable audiences and paged layout. Try the mouse and keyboard on both columns of a long report. Check a 40-character royal name, all three forms of address, district edges, sound control, the law history and a replaced policy. Compare an emergency intervention against the no-intervention forecast. On Windows launch the x64 build from a clean folder, run through a winter call and reload. Repeat across platforms with a copied slot. Record discrepancies separately from the automated checks.

## 0.3.4 narrative and ceremony

Run `godot --headless --script tests/continuity.gd`. The route matrix is two January document choices × two fuel choices × two February responses × three hearings. It seeds high trust to keep all hearing choices reachable. The regular two-route Ink test also covers low trust. Read the October line after keeping the note private then releasing the register. Check the second question to Tomas too.

On desktop, listen before and after the reminder, then toggle mute. Confirm assembly ambience stops outside government business. Verify a quiet reply, a cancelled decree, a seal pressed twice, a funded but unfinished grid and a later lit window. Check Lume and Marel at laptop size. Follow the first letter into April and the final letter into the year review.

## Card checks

Run godot --headless --resolution 1920x1080 --script tests/cards.gd. Confirm that a standalone Windows launch fills the display, F11 returns to a resizable window, controls remain reachable, and the last line of each reply is visible. Try the map arrows, every briefing topic, a cancelled signature, Treasury after a loan, and both routes of the Venn visit. Check who is speaking on a multi-person exchange and whether a reader can state the issue before answering. Keep the source checkout stable during the suite.

## 0.3.5 acceptance

Run tests/estate.gd for payment timing, energy, defence, two leases, appeals, confidence, the coup and the price on the parchment. In an exported build start with the switchboard, defer Fuel, find Health, then compare closing cash before and after. Meet the Kes staff in all four quarters. Try an August flight and separately an evacuation. Verify that the terminal, Gazette and fleet report agree. Inspect a short scene after a long one and hover over Kes at both ends of a line. On Windows check F11, the header, the sound mix and high DPI. Record unprompted feedback separately.
