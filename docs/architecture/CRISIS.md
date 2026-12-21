# Hope for a Future • 0.2.3

## Current entry points

Start at main.tscn and court.gd for presentation. sim/crown.gd owns the campaign and delegates to the appropriate economic model. Read ECONOMY.md for quantities, fiscal rules and the calibration protocol. The original game is isolated in legacy.tscn. Earlier design snapshots in the vision folder are historical where they conflict with the 2050 scenario.

## The year

January opens on the morning after the funeral. The king signs his proclamation, meets Tomas and takes the oath. The board is a quarterly planning session. January and July close before calls in February and August respectively. Those calls interrupt the clock. Their decisions affect the following month posting. March closes before the April hearing, June before July relief, September before October accounts and December before the confidence vote. The final message from Elin is unconditional. A palace coup takes precedence over all family variants.

One government administers all four districts. The king can issue orders concerning the royal household, stores, port, engineers and estates. Tal needs 106 votes out of 210 for parliamentary measures. The coalition has 112 seats with a starting estimate of 109 votes. The chamber counter modifies the estimate, and gaps between faiths and between territorial interests subtract support. Below 106 in December Tal falls. If Tomas has at least four influence points and Elin is hostile, the player also loses the Crown. Separate annual outcomes distinguish the grid settlement from a fragile majority.

## Treasury

Opening cash is 2,800M. Opening receipts of 5,000M less 4,600M operations and 810.2M debt interest produce a 410.2M ordinary deficit. The 1,500M reserve protects against worsening cash. An otherwise lawful proposal can proceed if projected cash reaches the floor or is at least as high as the current forecast. The shortfall and vote penalties remain until resolved. The rule compares incremental cash, including refinancing, instead of classifying orders by name.

## Content

The scene starts a fresh Ink knot per audience. GetVar reads state. SetFlag, Shift and TriggerDecree use the session bridge. The winter and spring council can launch ministers. In summer or autumn return_visit follows up on the recorded commitment. Regenerate content/reign.json after editing reign.ink. The compiled story runs offline.

content/council.json entries contain stable ID, then an array of title, district, problem, advice, quarterly cost in millions, authority, billing duration, last eligible quarter, opinion effects, headline, optional prerequisite and vote threshold. Selected long-lived project effects can outlast payments. Keep these amounts separate from policy-induced operating expenses. Preserve content IDs and the archived v022 directory.

## Persistence

Manual save is user://hope023.json. Interrupt checkpoint is user://hope023.json.auto. The menu can open hope022.json and its checkpoint without writing to either. Older economic worlds retain balance 022 when continued and re-saved. New campaigns use 023. Pre-economic files without econ use the older ledger until the next full quarter. The 2027 game retains its own slot.
