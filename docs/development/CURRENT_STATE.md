# Current state · Hope for a Future 0.2.8

**Resume here.** Release tag `v0.2.8` on `develop`. Parent release `v0.2.7` at `715d1d5`. Check the working tree for newer changes. This file is a replaceable snapshot. Older progress lives in [the changelog](../../CHANGELOG.md).

**Product boundary.** Offline Godot 4.8 standard project, authored Ink, one fictional country, four quarterly planning sessions and twelve monthly postings in 2050. January starts after Queen Mara’s funeral. December ends at the review. No second year, multiplayer, generated answers, autonomous world economy or general tactical combat. No packaged Windows executable.

## Already working

| Area | Current behaviour | Quick proof |
|---|---|---|
| Identity and story | Named king, 27 background combinations, name entry, Elin, Tomas, emergency rescheduling, callbacks | [Origins](../../tests/origins.gd), [loyalty](../../tests/loyalty.gd) |
| Governance | Cabinet, four private meetings, minister memories, 106-vote Assembly, hearings, decrees, 21 timed files by portfolio | [Cabinet](../../tests/cabinet.gd), [briefing](../../tests/briefing.gd) |
| Country | Four clickable operating districts group twelve provinces. Census and electoral seats are static. Shared political counters, jobs and production change | [District reconciliation](../../tests/briefing.gd) |
| Economy | Nine sectors, nineteen industries, quarterly accounts, forecasts, credit, debt, prices and shortages | [Economy](../../tests/economy.gd), [recovery](../../tests/recovery.gd) |
| Foreign affairs | East Sound dispute, Mera mediation, survey choices, war funding, supply checks and ceasefire. Dispatches follow those same facts | [Council](../../tests/state_council.gd), [dispatches](../../tests/dispatches.gd) |
| Persistence | Manual `user://hope028.json` plus `.auto`. Earlier 2050 slots import separately. Schema 2050, politics 2, current economic calibration 023, archived 022 | [Persistence](../architecture/SAVE_SYSTEM.md) |
| Endings | Economic, diplomatic and constitutional outcomes can coexist. Personal letters close the year | [Rules](../../GAME_RULES_AND_ENGINE.md) |

**Latest increment.** The outdated 2027 handoff is archived. A common manual and tested reference tables replace scattered instructions. Briefing now shows dispatches from Karsin and Mera, including the signed ceasefire instead of a stale hostilities report. No new stats or economic rebalance.

**Next task.** Start with [B1](BACKLOG.md). Test whether a fresh player can follow Leda’s request from the kitchen to a lawful order and see the difference between funding and completion. Record the first point of confusion. There is no authorisation here to expand the timeline. Without a desktop, review the 103–105 vote path in [B3](BACKLOG.md) against the existing tests and document ambiguities. Leave the human playtest open. B2 is complete.

**Verification.** Read [test evidence](TEST_REPORT.md) and [known limits](KNOWN_ISSUES.md) before claiming desktop quality. A headless pass cannot settle pacing, legibility or player understanding. For source ownership, commands and what to leave the next developer, use [handoff](HANDOFF.md).
