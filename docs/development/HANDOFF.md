# Engineering handoff

### 0.3.6 resumption

The first interactive knot is phone. The ruling persists as stay_work or split_work, then callback leads to winter. Do not move the choice into the origin loop. In Q3, photograph is optional and exclusive. The October document rule still depends on register. See [mandate tests](../../tests/mandate.gd) and [metadata](../../content/scenes.json). Entries in indent_only deliberately reserve the same space as a portrait. Use the existing four paintings only for their owners.

Assembly history is derived from s.signed and house, not the smaller set of exclusive statutes. Use court.statutes("Passed bills") for the complete list. New checkpoints rotate only after validation. Avoid calling save on both sides of a monthly interruption. The read-only year-end example only calls forecast and never closes a fifth turn.

Read [AGENTS.md](../../AGENTS.md) and [current state](CURRENT_STATE.md) first. Open the [manual](../../GAME_RULES_AND_ENGINE.md) for rules. Use this page to find the one path you need. All code paths below start at the directory containing project.godot.

The 032 policy adapter is [sim/policy.gd](../../sim/policy.gd). Change named council or extensions fields at the source. Inspect the 030 overrides before changing story text. Never edit released financial values in place. The UI, projections, blockers and enactment consume typed policy views. Check the historical replay in tests/clarity.gd after changing this boundary.

The current card pass lives in court.briefing, court.treasury_view, court.signing and court.dialogue. See [royal view](../../ui/royal_view.gd) for framing and portraits. [Folio](../../ui/folio.gd) measures long content after layout. Invisible containers cannot supply reliable text widths. The letters control therefore stays laid out while inactive. The two Venn visits use Crown.occasions, Ink knots last_bus and last_bus_return, and Crown.outcome. Verify an unused invitation, both routes, and a checkpoint resume with [cards](../../tests/cards.gd).

### 0.3.5 implementation

The phone, kes_winter, kes_spring, kes_summer, kes_autumn and december_call knots use the compiled Ink bridge. Check the matching BRIDGES keys, court.ink_paths, turn_card and the calendar. The final audience is optional by outcome. Approval and actual delivery use separate state. content/estate.json carries nine new named records and cases for each side. content/debate.json covers the other 39. Use Crown.obligations for scheduled payments, Charter.transfer for the one-time lease receipt and Economy.month for power imports. Energy in storage and foreign currency are different from Treasury cash.

The word definitions use RichTextLabel metadata and a mouse-transparent panel. ui/face.gd crops the portrait sheet into circles. ui/folio.gd measures the conversation before moving the background. Keep the is_inside_tree check when changing deferred layout. Test the definition, short reply placement and the longest multi-speaker passages.

### 0.3.4 continuity contract

Edit content/reign.ink and recompile with inkjs-compiler 2.4.0 using `inkjs-compiler -o content/reign.json content/reign.ink`. The study route has four responses through the order. The third advances from council to transfer_list and spends nothing. See tests/ink_check.gd and tests/state_council.gd. Keep April’s Nela Vos statement consistent with Fuel and generator. The October document depends on copy and register independently. Check witness separately. Re-run tests/continuity.gd after changing dialogue. Its literal checks intentionally require review when lines change.

The atlas coordinate system and labels live in province.gd. Update hit tests when replacing the painting. Use court.turn_card for dated correspondence, court.read_page for scene selection and ui/royal_view.gd for sound and roles. The kitchen and map are original generated stills. New ambient sounds are synthetic, with no voice samples. ui/insignia.gd draws the utility glyphs, crest and seal. The brief stamp is cosmetic. The same Crown method still validates and applies the decree.

## Find the owner

| Change | Start here | Trace and regression |
|---|---|---|
| Startup, map, menus, reports | [court.gd](../../court.gd) — menu, start, shell, board, district, briefing. [province.gd](../../province.gd) draws the schematic map. [Royal view](../../ui/royal_view.gd) owns the theme, sound and art. [Folio](../../ui/folio.gd) measures rows after layout | Preserve the 1360 × 820 logical layout. Check panel_bounds, briefing, ink_check and every page in clarity.gd. |
| Opening, text, character creation | [content/reign.ink](../../content/reign.ink), [lexicon](../../content/lexicon.json), court.begin, read_page, choose, finish_chapter | Recompile the matching JSON. Run origins and ink_check. Changing text only in JSON will be lost. |
| Minister and family reactions | [cabinet data](../../content/cabinet.json), [Crown](../../sim/crown.gd) VISITS, get_var, recollections, rapport, sponsor, personal_post | Test private and skipped routes, the real deadline and an older save. Cabinet and loyalty suites. |
| Law, vote, decree, visibility | [council](../../content/council.json), [extensions](../../content/extensions.json), [briefs](../../content/briefs.json), [unlocks](../../content/unlocks.json). Crown.revealed → docket → division → blocked → trigger_decree | Check both institutions, district, dossier and direct command. Verify enactment once, lapse, consequences, actual cash and replay. Update the manual tables. |
| Forecast and negotiation | Crown.projection, can_offer, negotiate, grant, regional_response, read_save and court.compare | Both forecasts settle a deep copy. Reconcile the travel fund in forecast and replay. Run the old031 fixture and both seeded cost branches in [clarity](../../tests/clarity.gd). |
| National laws and assets | [Law data](../../content/laws031.json), [charter model](../../sim/charter.gd), Crown.statute, authority_cap, forecast, read_save, court.statutes | Test sale, repurchase, same-quarter refusal, later replacement, historical replay and three-month cash posting in charter.gd. |
| Monthly notes and district reports | [Annals](../../sim/annals.gd), court.season_letters, district and compact, [regalia](../../regalia.gd) | Check all four tabs at each pin and both scene navigation and save interruptions. |
| Public mood, East Sound and family time | [New files](../../content/state030.json), [policy overrides](../../content/updates030.json), [route model](../../sim/living.gd), Crown.invitation, satisfaction, recovery, reputation, delivered, readiness and the last three Ink audiences | Run living.gd. The overrides use council row indices. Preserve 029 and earlier replay. |
| Construction and winter estimates | [Project data](../../content/projects029.json), [development](../../sim/development.gd), Crown.opens, winter_plan, growth_goal and court.works_view | Run development, state_council and panel_bounds. Keep calibration 023 unchanged and check first active month, no compounding, preview and reload. |
| Timing, warnings, money | Crown.forecast, month_supply, month_demand, reserve_outlook, run_months, read_save. [economy.gd](../../sim/economy.gd) budget → installment → month → settle | Compare month rows with quarter ledger and reports. Run economy, recovery and the interrupted campaign. Freeze old calibrations before changing replay mathematics. |
| Local figures | [districts](../../content/districts.json), [sectors](../../content/sectors.json), [industries](../../content/industries.json), Crown.profile | Census ≠ simulated migration. Verify 18.4M residents, 210 seats, 112 coalition and national totals. |
| Foreign response and victory | [cables](../../content/cables.json), Crown.dispatch_id, hearing_ids, readiness, crisis_note, foreign_result and court.briefing | Test the transition immediately after a choice and after reload. Distinguish a motion from a mandate. Run dispatches and state_council. |
| Endings and paper trail | Crown.national_result, foreign_result, constitutional_result, personal_post, [gazette data](../../content/gazette.json), court.board and gazette | Verify overlapping outcomes, chronological headlines, Elin contact and old completed saves. |
| Save import | [Persistence notes](../architecture/SAVE_SYSTEM.md), court.menu, resume, close2050, Crown.save_game and read_save | Preserve fixtures. Reject impossible data without replacing the running campaign. |
| Legacy compatibility only | archive/2027/legacy.tscn and archive/2027/main.gd, sim/reign.gd, sim/order_planner.gd, sim/quarter_ledger.gd, sim/quarter_resolver.gd, sim/biography.gd, sim/prologue.gd, content/kingdom.json and io/ | foundation, prologue and run cover 2027. Their high counts do not certify the 2050 scenario. |

## One trace to reproduce before changing a rule

Start on a disposable test path. With a fresh Crown, Grid is hidden. Port costs 65M and two authority. After release, Grid needs 106 supporters. In Q1, sign both with no other measures. The forecast is 2,184.8M. A further 140M is due in Q2. The first quarter under this plan has no emergency fuel. At closure the three transfers still occur. Do not attribute the separate February heating outcome to the January shipment.

The board uses run_months, pauses after January, and resumes with the pending answer. A debug close_turn skips the authored response and cannot prove the player saw it. Q2 starts with more commercial domestic supply. The completion headline appears at its end. Reopen Q3 and find Extension in Assembly → Health → Venn. Its funds and majority remain separate checks. For a solvent enactment, follow the Notes-funded fixture in [loyalty.gd](../../tests/loyalty.gd). Save, reload and compare totals before calling a change finished.

## Safe work sequence

1. Reproduce on the current branch. Read [tests](TEST_PLAN.md). State the intended player-visible difference, affected IDs and which old behaviour must survive.
2. Extend the smallest owner. Reuse existing flags, fields and content IDs. For a new consequence document its start, duration, expiration, late case, feedback and save path. Put new action checks in Crown. Render resulting state in court.
3. Add a failing example first where practical. Test the positive, blocked, repeated, skipped and interrupted paths that apply. Validate old worlds and late obligations. Keep old fixture files untouched.
4. Run the runners. Update the manual and check links. If release version changes, review project.godot, menu version/imports, SLOT, current snapshot, README, test evidence and changelog together. A version bump alone does not warrant a new calibration.
5. For distribution, include project.godot at the project root, .uid files, scripts, sources, compiled story, content including v022, assets, addons, licences, tests and docs. Exclude .godot, private saves, local logs and credentials. A local Git history can accompany a private developer bundle. Never publish without permission. Import from an empty directory and launch headlessly. Check desktop behaviour separately.

## Leave a usable stopping point

Replace the snapshot, including interruptions. Use the following fields if work remains in progress.

- **Baseline and branch** — tag or commit, branch, dirty files and which belong to the user.
- **Player problem** — one observed symptom and how to reproduce it.
- **Completed** — behaviour now working, files changed, decisions and trade-offs.
- **Still open** — failing case, exact error, last verified step and approaches already tried.
- **Continuity** — save versions, changed dependencies, migrations, unresolved narrative promises.
- **Evidence** — commands actually run, environments, failures and untested platforms.
- **Next action** — one path, expected result, stopping condition. Update backlog status. Move completed work to the changelog.
