# Briefing and district views

Use [the common manual](../../GAME_RULES_AND_ENGINE.md) for the complete rules and [the persistence guide](SAVE_SYSTEM.md) for compatibility.

## Reading before acting

The map shows a district summary. Clicking a pin opens a district report. Its first screen covers residents, affiliations, elected seats and economic output. Related files are reached through the appropriate institution and portfolio. Selecting a pin never opens a vote. Reports remain available in December.

Briefing combines official cables with a defence assessment, expected shortages, household indicators, fiscal risk, opposition activity and the whip’s estimate. Statements reflect known events in the current session. The reserve projection assumes no additional discretionary draws. It uses the same monthly supply and demand functions as settlement. A closed quarter reports actual accounts. The four-quarter game still has no autonomous foreign-policy simulation or population migration.

Council starts with hearings. A player seeking legislation must open Royal decrees or Assembly, then choose a portfolio. No general list combines military, fiscal and civilian files. An available subject may disappear after its last file expires. Enacted files remain in their original subject. The Gazette records successful votes. A dossier first describes the problem, the people affected, advice and the cost of waiting. Read cost and terms opens a separate preview. Only the final seal or vote enacts the policy. A public hearing makes its own limited commitment without enacting a bill. Ink audiences can make decisions directly, including January fuel after Leda’s explanation.

### Card navigation

A briefing shows one subject at a time. Use the subject tabs for direct access or the arrows to cycle. During the war or ceasefire, the first card is the foreign dispatch. A projected reserve breach otherwise puts Treasury first. Crown.dispatch_id chooses the message and respects the ceasefire. Long text has arrow controls and no numbered footer. Court business belongs in Council.

## Parliament

The 210 seats include 112 coalition deputies. At opening, 109 are expected to support Tal on confidence. For the current scenario, start from 109 plus Chamber. Calculate one deduction for Coast versus Inland and another for River versus Lantern. The first two points of each gap are tolerated. Each further two points or fraction cost one deputy, capped at three per gap. An individual choice can therefore help one district without immediately eroding support. A government still needs 106 in December.

Assembly support starts from current confidence. Independent groups add zero to three votes according to the specific proposal. A candid minister who met the monarch may add one vote on a matching bill. Fiscal bills that improve a forecast under 1,500M attract four extra recovery votes. At 103–105, an available public committee hearing adds three votes for this bill only. This uses one slot per quarter, cannot stack on the same bill and lasts for the proposal’s lifetime. Both the slot and the pledge survive save and reload. Public hearings are optional. Authority, appropriation, deadline and cash rules remain independent. A majority above 112 can include opposition votes.

For example, at 103 confidence votes the night clinics receive 106. Machine tools receive 105 and could pass after a public hearing. Opening a report or reading terms does not use that hearing. Royal decrees do not check confidence. A failed vote projection changes nothing.

## Data and assumptions

- content/briefs.json maps each policy ID to its portfolio, short narrative and deferral. Assembly entries also include independent support and group. The typed policy exposes votes. A zero means a royal decree. A value of 106 means an Assembly bill.
- content/districts.json groups the master design’s twelve provincial populations into four playable reports totalling 18.4 million. Groupings, demographic shares, district seat splits, local descriptions and political leanings are scenario assumptions. Faith shares simplify the two council constituencies. These census values do not change with policies.
- Political sentiment is the existing shared Inland or Coast counter. The parliamentary seats are historical election results. Neither is an independent district opinion poll.
- Each parent sector belongs to one operating district per sectors.json. Its industries follow that assignment even where the physical project is elsewhere. Opening estimates use existing weights and largest remainders. Thereafter use the last posted quarter’s detail and employment. All four profiles must sum to national output and jobs.
- Stores is a defence decree under an existing appropriation, available in October after Passage, before the fleet decision, with fewer than two reserve units. The decree costs 45M once, one authority and one coastal point. It transfers two stock units. A fleet order is still necessary to dispatch them. Existing fiscal calibration remains 023.

## Regression checks

Run tools/test.sh or tools/test.ps1. The incompatible ternary warning is promoted to an error. tests/briefing.gd covers account reconciliation, previews, routing, independent support, hearings, reserve estimates, legacy profiles and military supply. tests/loyalty.gd opens the new district and portfolio views when checking the maternity project. Keep the active economic code and saved receipts consistent when adding a policy.

## Foreign dispatches

Crown.dispatch_id selects an authored entry from content/cables.json. A truce takes precedence over wartime reports. Otherwise the October message follows the final fleet order or August pier result. A joint accord, protected return or ordinary standstill supersedes an earlier motion. Before resolution, Mera talks change the July draft. The final review reads actual outcomes. Calibration 022 has no dispatch. Selection performs no writes. See tests/dispatches.gd.

## 032 changes

A shortfall of one to four votes can also be negotiated in the first three quarters. The contract and bill pass in one action. The four deputies support that bill alone. Next quarter claims cost 20M or 45M even after a replacement law. The free public hearing still covers a shortfall of one to three votes.

Compare actual group output to its starting total at each close. A change of at least three percent in either direction moves that region’s standing by one. When both groups move the same way, Tal gains or loses one deputy. District reports retain fixed historical seat counts. See the rules manual for the payment and projection details.
