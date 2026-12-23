# Scenario implementation index · 2050 · 0.3.6

**0.3.6** · Begin a reign, rule on access to Kes, then follow the paperwork through July and October. Assembly → View enacted laws includes every successful bill. The reserve target is 1,500M. New 032 spending that worsens a forecast under 900M is refused. Resume latest uses three checkpoints. Earlier 0.3.x saves are in the picker. Use 1–9 on visible replies, Enter for a single reply, arrows for conversation cards, G for the glossary, Esc for menu confirmation.

Current calibration 032 opens with 2,800M. Quarterly interest starts at 810.2M and the no-order March balance is 2,389.8M. Use user://hope036.json and its .auto companion. Historical 031 imports retain the earlier calculations. The 2027 launcher is in archive/2027.

For a blocked vote, trace court.dossier → Crown.division → can_hear or can_offer. For an economic forecast, trace Crown.projection → close_turn → run_months → model.settle → regional_response. A grant belongs in fees exactly once, including in read_save. See tests/clarity.gd.

The single [rules manual](../../GAME_RULES_AND_ENGINE.md) owns the calendar, exact effects, arithmetic and ending conditions. This index records **where to make changes**. Start with [the handoff](../development/HANDOFF.md) when resuming work.

| Surface | Where to extend it | Main risk |
|---|---|---|
| Opening and seasonal scenes | [Story](../../content/reign.ink), court.begin and finish_chapter | Unexpected time jumps or repeating effects on resume |
| Government action | [Named policy records](../../content/council.json), [additions](../../content/extensions.json), [gates](../../content/unlocks.json), [explanations](../../content/briefs.json) | Revealing a follow-up before completion, changing old receipts |
| Private invitation | [Cabinet guide](CABINET.md) | Losing the current visit or inventing a prior meeting |
| Intelligence and reports | [Briefing guide](BRIEFING.md), [foreign dispatches](../../content/cables.json) | Revealing a future result or contradicting a ceasefire |
| External and domestic settlement | [State council](STATE_COUNCIL.md) | Treating outcomes as mutually exclusive |
| Financial and save integrity | [Economy](ECONOMY.md), [replay](SAVE_SYSTEM.md) | Applying new coefficients to old records |

**Table contract.** The current council and extensions files contain named records. Policy.pack converts them for older models. The following positions describe the packed compatibility table only. Indices 0–3 are title, operating district, problem and advice. Indices 4–7 are quarterly fee in millions, authority cost, fee duration in quarters (zero means through year end) and last signing quarter. Index 8 is a dictionary of opinion shifts. Index 9 is its public headline. Optional index 10 is the prerequisite ID or an empty string. Index 11 is the parliamentary majority. Row length selects jurisdiction. A decree with a prerequisite can be eleven entries long. Do not append optional fields casually.

Brief rows contain topic, human background and consequence of deferring. Bills also include the independent-vote bonus and group. A gate can add a start quarter, any acceptable evidence flag or a completed project with elapsed periods. Stores and the two reserve grants also have explicit checks or effects in Crown. Add a new economic effect only with an explicit owner, forecast, posting, expiry and replay example.

The player menu now offers only 0.3.x imports, including hope035.json and hope034.json. The 2027 scenario and older snapshots remain historical test materials. The 2050 campaign can store the prospective 2051 agenda. It cannot advance past December.
