# Current state · Hope for a Future 0.3.6

**Repository preparation.** The playable baseline is tag v0.3.6. Repository documentation, continuous integration and tools sit above the tag. Inspect the actual remote and Actions before reporting publication. [Agent workflow](../../CONTRIBUTING.md) explains how to divide work. B6 records a conflicting role for Nara Vey. Start independent work with B1, B7 or B8.

**0.3.6** · Begin a reign, rule on access to Kes, then follow the paperwork through July and October. Assembly → View enacted laws includes every successful bill. The reserve target is 1,500M. New 032 spending that worsens a forecast under 900M is refused. Resume latest uses three checkpoints. Earlier 0.3.x saves are in the picker. Use 1–9 on visible replies, Enter for a single reply, arrows for conversation cards, G for the glossary, Esc for menu confirmation.

**Resume here.** Release tag `v0.3.6` on `develop`. Parent release `v0.3.5` at `82fd0ed`. Check the working tree for newer changes. This file is a replaceable snapshot. Older progress lives in [the changelog](../../CHANGELOG.md).

**Product boundary.** Offline Godot 4.8 standard project, authored Ink, one fictional country, four quarterly planning sessions and twelve monthly postings in 2050. January starts after Queen Mara’s funeral. December ends at the review. No second year, multiplayer, generated answers, autonomous world economy or general tactical combat. A Windows x64 export accompanies the source. Native desktop verification remains open.

## Already working

| Area | Current behaviour | Quick proof |
|---|---|---|
| Identity and story | Named monarch with three forms of address, 27 background combinations, name entry, Elin, Tomas, emergency rescheduling, callbacks | [Origins](../../tests/origins.gd), [loyalty](../../tests/loyalty.gd) |
| Governance | Cabinet, four private meetings, minister memories, 106-vote Assembly, hearings, decrees, 48 timed files by portfolio | [Cabinet](../../tests/cabinet.gd), [briefing](../../tests/briefing.gd) |
| Country | Four clickable operating districts group twelve provinces. Census and electoral seats are static. Shared political counters, jobs and production change | [District reconciliation](../../tests/briefing.gd) |
| Economy | Nine sectors, nineteen industries, quarterly accounts, forecasts, credit, debt, prices and shortages | [Economy](../../tests/economy.gd), [recovery](../../tests/recovery.gd) |
| Foreign affairs | East Sound dispute, Mera mediation, survey choices, war funding, supply checks and ceasefire. Dispatches follow those same facts | [Council](../../tests/state_council.gd), [dispatches](../../tests/dispatches.gd) |
| Persistence | Manual `user://hope036.json` plus `.auto`. Earlier 0.3.x slots import separately. Schema 2050, politics 2, current economic calibration 032, archived 031, 030, 029, 023 and 022 | [Persistence](../architecture/SAVE_SYSTEM.md) |
| Endings | Economic, diplomatic and constitutional outcomes can coexist. Personal letters close the year | [Rules](../../GAME_RULES_AND_ENGINE.md) |

**0.3.5.** The Kes lease spans all four quarters. The new choices include the commercial grid, district heat, storage, army engineers, an air route, licensing appeals and two leases. Nine cabinet profiles, 48 proposals, a closing audience and conditional 2051 priorities. The two new paintings show Kes and the music room. See [estate checks](../../tests/estate.gd) and manual section 2. Native presentation and a blind pacing test remain open.

**0.3.4.** The kitchen, painted atlas, quiet dialogue replies, speaker roles, quarter letters, royal parchment, animated seal, compact controls and separate Assembly sound are implemented. [Continuity](../../tests/continuity.gd) plays 24 routes. The January note determines which slip Elin has. April determines whether the register is sealed. Isel’s January reserve and February crew are independent. No economics changed. Use the menu to import 0.3.3.

**0.3.3.** The standalone project starts fullscreen and centres the 1360 × 820 design within the expanded viewport. The map has a district summary. Six briefing cards separate topics. Treasury has a cash flow statement, decrees have a signature review, and conversations show marked speakers. A Venn visit in April leads to an October follow-up with two outcomes. Read [card tests](../../tests/cards.gd) and sections 2 and 4 of the manual. The game imports 0.3.2 saves without changing their economic calibration.

**0.3.2 foundations.** See [clarity checks](../../tests/clarity.gd). The shared 2050 control has its own theme and measured pages. The 0.3.5 atlas supersedes the old polygon map. The law book separates proposals, current laws and history. Development is organised by goal and construction status. Term sheets compare two settled copies and show vote components and multiple reasons for refusal. New games add regional feedback and a travel agreement for borderline votes. Pre-audience snapshots restart the intended Ink knot. Tal’s four conversations, the hospital records and the trustee hearing have December callbacks. Art uses a six-region atlas. The sound loop is optional.

**0.3.1 foundations.** National legislation, an eight-point base and full recovery, ownership transfers, cabinet and summit audiences, an inauguration, an autumn review, the paper fish scene, monthly letters, district tabs and royal styling. See [charter tests](../../tests/charter.gd) and manual section 4. Scope remains one year.

**Previous release.** Funding changes standing before delivery. New seasonal Ink scenes, public satisfaction, authority recovery, naval procurement, a mobile battery and a reputation-gated Mera agreement are covered by [living kingdom tests](../../tests/living.gd). Read manual sections 4 and 6.

**Retained foundations.** The outdated 2027 handoff is archived. A common manual and tested reference tables replace scattered instructions. Briefing now shows dispatches from Karsin and Mera, including the signed ceasefire instead of a stale hostilities report. New reigns add three earned attributes, four construction files, the winter estimate and a two-of-three economic target. See [development tests](../../tests/development.gd) and manual section 8.

**Next task.** Start a fresh game, inspect both Kes rulings and the optional July photograph. Ask the player to explain who changed the plan before October. Then start with [B1](BACKLOG.md). Test whether a fresh player can follow Leda’s request from the kitchen to a lawful order and see the difference between funding and completion. Record the first point of confusion. There is no authorisation here to expand the timeline. Without a desktop, review the 102–105 vote path in [B3](BACKLOG.md) against the existing tests and document ambiguities. Leave the human playtest open. B2 is complete.

**Verification.** Read [test evidence](TEST_REPORT.md) and [known limits](KNOWN_ISSUES.md) before claiming desktop quality. A headless pass cannot settle pacing, legibility or player understanding. For source ownership, commands and what to leave the next developer, use [handoff](HANDOFF.md).
