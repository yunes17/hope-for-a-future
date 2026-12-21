# Hope for a Future • 2050

Start in winter. All choices converge on the freight slip. The oath follows the name entry. The private diary in Gazette records established facts. See content/reign.ink for authored callbacks. The three independent memories have 27 combinations.

| Memory | Effect |
|---|---|
| Grid engineering | +2 starting energy and an electrical question |
| Night dispatch | +1 authority and a freight question |
| Cooperative accounts | +1 Assembly support and a payment question |
| Spare key, estrangement, caring for Dad | Elin +2, −1 or +1 and different spring dialogue |
| Answer callers | Inland +1. Both February responses honour the call and gain a deputy. |
| Exercise personal command | Authority +1. A port release by June earns +1 before refresh. |
| Protect family time | Elin +1. Emergency duty moves breakfast to lunch without penalty. |

The model stores discrete flags, bounded relationship counters and resource pools. Cash uses integer thousands of crowns with no artificial ceiling. See ECONOMY.md for current amounts. The original 50M monthly deficit applies only to historical periods. Measures and any September redemption settle at the quarter boundary. Energy starts at four of eight. Monthly production is one plus active fuel in Q1 and one after grid installation in a prior quarter. Demand is one, rising to two in January, February, July, August and December. A deficit that leaves the reserve empty costs one vote. Authority starts at four of six and recovers two after each quarter. These are original scenario coefficients.

The board calls run_months once per session. It stops before February and August, writes a separate checkpoint and hands control to Ink. Finishing the audience resumes the same quarter. The monthly ledger survives reload. close_turn is a simulation shortcut that bypasses the interactive decisions for debug use. Emergency decisions are authored for those two months. The year still ends in December.

The renamed app reads previous 2050 saves from the standard Godot desktop directory for The Narrows. Imported saves keep their original ledger and start with four energy and unspecified new background memories. An offset skips already posted months. 2050 writes use hope2050.json and hope2050.json.auto in the new user directory. A desktop user save and a Windows graphical run remain unverified. Never change the archived financial rows when adding later years.
