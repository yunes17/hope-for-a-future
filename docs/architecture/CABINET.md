# Cabinet relationships in 2050

From Council, read Cabinet profiles or accept the current private invitation. The reports separate the minister’s personal history from events the player actually witnessed. Opening a profile is read-only. A conversation takes two replies, has no calendar or cash cost and ends back at the profile. Save between scenes. The current invitation also appears at quarterly review.

## Calendar and consequences

| Session | Conversation | What can change |
|---|---|---|
| January | Elena and the carbon copy | Anonymous review or recusal. A candid Elena can secure one independent vote on domestic notes or refinancing. |
| April | Rima and the green stool | An elected apprentice representative or a joint record. A candid Rima can secure one independent on clinics or training. |
| July before the buoy line | Tarin and the radio | A direct line between fishing crews can secure safe passage during a standstill. Coastal standing falls by one rather than two. The ministry route preserves the ordinary options. |
| October | Tal and the extra plate | If both women have met the King privately and both are candid, a joint statement can gain two confidence votes. Tal can face the opposition himself or preserve separate statements. |
| December | Private correspondence | Letters refer to actual decisions. A coup or civil war changes the tone of the personal message. Elin’s separate message is preserved. |

## Rules for authors

- content/cabinet.json stores character profiles and memory weights. sim/crown.gd derives rapport from unique flags and signed measures. No duplicated relationship counter is saved. Score ranges from −3 to 4. Negative is guarded, zero or one is professional and two or more is candid. F8 shows scores in debug builds.
- A minister’s endorsement needs a completed private meeting. It is added to the relevant division once, independent of the public hearing. It does not grant general confidence. A bill already signed keeps its recorded tally. A missed meeting does not cause a penalty.
- Acquisition time matters. A Training signature in Q3 can improve Rima’s view of current policy, but cannot recover the June pledge or reopen its associated negotiation. The funded_june key checks the signing quarter. Tarin cannot offer new survey terms after a hearing or after the motion has been tabled.
- VISITS in sim/crown.gd maps each quarter to a character and mutually exclusive closing flags. The ink knots are carbon, stool, radio_hour and spare_plate. Recompile content/reign.ink with inkjs-compiler -o content/reign.json content/reign.ink. Keep private matters in the profile and letters. Do not publish them in the Gazette.
- The 0.2.7 slot is hope027.json with an independent .auto checkpoint. The previous 0.2.6 slots remain readable. Older 023 campaigns derive memories from existing policies and flags. No conversation is backfilled. Calibration 022 keeps the original audience catalogue.

## Verification and display

Run tools/test.sh or tools/test.ps1. Both compile court.gd explicitly. The project treats shadowed_variable_base_class and incompatible_ternary as errors. Preserve these checks when adding UI panels. tests/cabinet.gd exercises both routes, deadline enforcement, memory, votes and replay. tests/panel_bounds.gd checks logical button sizes, horizontal overflow and fixed panels against the 1360 × 820 design canvas. This cannot confirm physical readability after editor scaling. Use a standalone game window and F11 for a larger view.
