# Current state · Hope for a Future 0.3.1

**Resume here.** Release tag `v0.3.1` on `develop`. Parent release `v0.3.0` at `901020c`. Check the working tree for newer changes. This file is a replaceable snapshot. Older progress lives in [the changelog](../../CHANGELOG.md).

**Product boundary.** Offline Godot 4.8 standard project, authored Ink, one fictional country, four quarterly planning sessions and twelve monthly postings in 2050. January starts after Queen Mara’s funeral. December ends at the review. No second year, multiplayer, generated answers, autonomous world economy or general tactical combat. No packaged Windows executable.

## Already working

| Area | Current behaviour | Quick proof |
|---|---|---|
| Identity and story | Named king, 27 background combinations, name entry, Elin, Tomas, emergency rescheduling, callbacks | [Origins](../../tests/origins.gd), [loyalty](../../tests/loyalty.gd) |
| Governance | Cabinet, four private meetings, minister memories, 106-vote Assembly, hearings, decrees, 39 timed files by portfolio | [Cabinet](../../tests/cabinet.gd), [briefing](../../tests/briefing.gd) |
| Country | Four clickable operating districts group twelve provinces. Census and electoral seats are static. Shared political counters, jobs and production change | [District reconciliation](../../tests/briefing.gd) |
| Economy | Nine sectors, nineteen industries, quarterly accounts, forecasts, credit, debt, prices and shortages | [Economy](../../tests/economy.gd), [recovery](../../tests/recovery.gd) |
| Foreign affairs | East Sound dispute, Mera mediation, survey choices, war funding, supply checks and ceasefire. Dispatches follow those same facts | [Council](../../tests/state_council.gd), [dispatches](../../tests/dispatches.gd) |
| Persistence | Manual `user://hope031.json` plus `.auto`. Earlier 2050 slots import separately. Schema 2050, politics 2, current economic calibration 031, archived 030, 029, 023 and 022 | [Persistence](../architecture/SAVE_SYSTEM.md) |
| Endings | Economic, diplomatic and constitutional outcomes can coexist. Personal letters close the year | [Rules](../../GAME_RULES_AND_ENGINE.md) |

**Latest increment.** National legislation, an eight-point base and full recovery, ownership transfers, cabinet and summit audiences, an inauguration, an autumn review, the paper fish scene, monthly letters, district tabs and royal styling. See [charter tests](../../tests/charter.gd) and manual section 4. Scope remains one year.

**Previous release.** Funding changes standing before delivery. New seasonal Ink scenes, public satisfaction, authority recovery, naval procurement, a mobile battery and a reputation-gated Mera agreement are covered by [living kingdom tests](../../tests/living.gd). Read manual sections 4 and 6.

**Retained foundations.** The outdated 2027 handoff is archived. A common manual and tested reference tables replace scattered instructions. Briefing now shows dispatches from Karsin and Mera, including the signed ceasefire instead of a stale hostilities report. New reigns add three earned attributes, four construction files, the winter estimate and a two-of-three economic target. See [development tests](../../tests/development.gd) and manual section 8.

**Next task.** Start with [B1](BACKLOG.md). Test whether a fresh player can follow Leda’s request from the kitchen to a lawful order and see the difference between funding and completion. Record the first point of confusion. There is no authorisation here to expand the timeline. Without a desktop, review the 103–105 vote path in [B3](BACKLOG.md) against the existing tests and document ambiguities. Leave the human playtest open. B2 is complete.

**Verification.** Read [test evidence](TEST_REPORT.md) and [known limits](KNOWN_ISSUES.md) before claiming desktop quality. A headless pass cannot settle pacing, legibility or player understanding. For source ownership, commands and what to leave the next developer, use [handoff](HANDOFF.md).
