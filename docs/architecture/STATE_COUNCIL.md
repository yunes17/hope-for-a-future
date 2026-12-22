# State Council and the 2050 settlement

Use [the common manual](../../GAME_RULES_AND_ENGINE.md) for the complete rules and [the persistence guide](SAVE_SYSTEM.md) for compatibility.

The player governs with a cabinet, an elected Assembly and personal powers over the royal household and emergency stores. The first year ends in December. Future campaigns may continue from a stable settlement, diplomatic accord or economic success. The current build does not simulate 2051.

## Political calendar

Six new optional Ink audiences run from the map, Council or quarterly review. Only current hearings are listed. The review offers one last chance to deliberate before time advances. The Gazette records the choices. The Council estimates a majority at the time of each vote, so order matters.

| Time | Audience | Consequence |
|---|---|---|
| January | A committee afternoon | Elena’s published debt books gain two deputies and unlock a summer budget hearing. Rima offers three votes conditional on Training by June. The faith meeting instead improves the weaker delegation or adds one deputy on a tie. |
| April | The eastern claim | Tarin can secure Mera’s participation or release a berth for refits. A refit loses one coastal point and supplies one readiness condition. |
| July | Four undecided deputies | A political sponsor or a territorial gap brings the whip. Finance can add two deputies. A funded labour pact can raise coastal standing by two. A revised route closes up to two points of territorial disparity. |
| July | The buoy line | The spring talks allow a joint survey with Karsin. A standstill costs two coastal points. Tabling the armed crossing reveals a separate appropriation. Without an agreement or enacted vote, July defaults to the standstill. |
| October | The last supply run | Only during war. Spend two energy units, hold with existing stores, or withdraw under a ceasefire. Waiting defaults to holding. |
| October | The relief road | Cash below 1,500M and support below 106 expose a relief blockade. Joint escorts add two deputies. Armed clearance costs two and creates the risk of civil war. Inaction does not order clearance. |

Party support is a bounded aggregate. A vote gained at the counter cap can be absorbed by the cap. Ministers remember specific commitments through durable flags. They have no separate autonomous daily schedules. See [the cabinet guide](CABINET.md) for private meetings and endorsements. Family members can disagree and always remain loyal. The security hearing and General Varo remain independent of the Karsin crisis.

## Fiscal and strategic rules

Passage is an Assembly law in content/extensions.json. content/unlocks.json requires a motion in Q3. Approval requires 106 votes and the ordinary reserve check. Approval costs one point of Chamber support. The 180M summer and 180M winter commitments share the ordinary appropriation ledger. The second payment covers demobilisation even if a ceasefire is agreed. Refinancing costs remain separate. For example, an active Bond and Passage alone incur 195M in Q4.

The military layer represents the ability to sustain one disputed shipping lane. At least two of operational patrols, August resupply and the October lift win access. In 030 a delivered drive order substitutes for refits and dispatching the leased battery supplies the ramp. See manual sections 4 and 6 for seasonal scenes and trade. Otherwise Karsin forces an armistice. A negotiated ceasefire preempts the military result. This is a single theatre. The scenario does not model battalions, casualties, territory transfers or a general war economy.

## December outcomes

Combine domestic, external and constitutional results so that a foreign victory can coincide with a fallen government. Each reads closing accounts and recorded choices, without random rolls.

- An economic crash needs both cash below 900M and Q4 real output below 19,500M. An armed split plus that crash and fewer than 106 deputies escalates to civil war. A reserve breach alone is insufficient.
- Economic powerhouse requires a peaceful year without Passage, at least 106 votes, 1,500M cash and any two of the following in 029, 030 and 031 (all three in 023) — Q4 real output of 20,850M, exports of 5,080M and 7,750,000 jobs. Treasury shows progress. These are game balance thresholds, not real-world forecasts.
- The external result records the accord, standstill, victory, defeat or ceasefire. The constitutional result separately checks for a military coup, confidence loss or survival. Elin’s message remains available in every ending.

## Maintenance

Read sim/crown.gd for hearing_ids, crisis_note, minister_advice, readiness and the three result functions. content/reign.ink is the editable story. Compile with inkjs-compiler -o content/reign.json content/reign.ink. Keep authored IDs stable. The compiled version is included and has no online requirement.

Run tests/state_council.gd with the full test runner. The prosperity scenario plays the opening, all calendar interrupts and the end vote. Other tests isolate audiences against legal starting states and use the simulation shortcut for unrelated scenes. A 023 campaign imported late does not receive fictitious earlier hearings or retroactive foreign decisions. The frozen 022 campaign does not receive the new hearings or new appropriations.
