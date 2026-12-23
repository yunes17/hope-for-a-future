# Release verification · 0.3.6

The test environment is Linux with Godot 4.8 standard, headless. This is a point-in-time report. Rerun [the test plan](TEST_PLAN.md) for a changed checkout.

- The baseline game was exercised before the handoff revision. The updated suites cover the current campaign, the frozen 2027 prototype and saved fixtures. Counts measure assertions, not unique player paths.
- The current dispatch suite covers the authored messages including the new air route, an empty legacy or review response, and read-only lookup. It supplies selected flags directly for branch isolation. Independent campaign tests play Ink scenes.
- The handoff check compares generated values with the working rules. It cannot detect every stale sentence or judge the story.
- Windows rendering, native launch, a real player’s save and unaided player comprehension remain unverified. The editor’s small embedded viewport may scale down a logically valid canvas.

See the changelog for release-specific evidence. Do not carry an earlier run forward as proof of later behaviour.

## 0.3.6 evidence

The full suite passed from a clean extraction, including 40 randomized campaigns, 24 continuity paths, 148 estate assertions and 399 mandate assertions. The 48-policy reference matched. All 23 JSON digests matched the unpacked Windows export. The exported PCK passed 1,209 campaign and 681 card checks under Linux Godot 4.8. Its SHA-256 is 52bcf316639647c76234510c89d0ec5ee48688bda7a4bd14c7b6cfbad479d824.

The unchanged 0.3.5 baseline passed. The new mandate suite covers both initial rulings and both responses to the disputed photograph, the October reference, guarded chapter entry, speaker coverage, the complete bill register, blocked previews, signed numbers and fallback after a damaged checkpoint. Eligibility fixtures isolate individual scenes. They are separate from end-to-end playthroughs.

An additional local check created a 0.3.5 Q2 save with Tools and Notes. The exported 0.3.6 data loaded 3,494.8M and both signed dates. After passing Appeal and closing Q2, a new save reloaded in July with all three bills in Passed bills. The original file digest stayed unchanged. This is a generated fixture, not an external player save.

Two scripted paths through the exported opening, study and Kes chain examined 72 cards at body sizes 18 and 21. No reply-only card or out-of-bounds row was found in this sample. Measurement uses the logical viewport. The host could not start a graphical X display. Fullscreen, sound and physical text quality remain open.

## 0.3.5 evidence

The 0.3.4 baseline passed. During development the regression runner detected a detached conversation layout and later a stale generated policy table. The layout was fixed, the manual regenerated and the handoff check rerun. Clarity exercised 40 campaigns and 403 column views. Final separate checks passed for 24 continuity routes, 148 estate assertions and 48 policies in the manual.

The exported Windows pack passed both campaign routes (1,209 checks) and 670 presentation checks in Linux headless Godot. A separate run advanced visible story controls through the switchboard, the four seasonal bridges and the December audience, using direct simulation calls for the desk orders and quarter transitions. Native Windows rendering, pointer hit testing, perceived pacing and the sound mix remain open.

## 0.3.4 evidence

The isolated 0.3.3 baseline and the Bash runner passed. Continuity covered 24 combinations through December. The final reply placement adjustment was retested with 520 button bounds checks, 40 seeded campaigns, 360 column views and the exported pack. The 16:9 test now lays out a 1458 × 820 parent directly because the headless display can report a square viewport even when passed a resolution. It checks the centring of the stage and the last response position.

The Windows release uses a fresh pack and the 4.8 x64 runtime from 0.3.3. In Linux headless Godot the final pack passed both campaign routes (1,031 checks) and 642 card checks. A separate visible-control run reached the map in 18 presses with Fuel signed, including three next-card arrows. The exercise activated button signals. Native mouse input, display scaling, paint quality, audio mix and native Windows launch remain open.

## 0.3.3 evidence

The isolated 0.3.2 baseline passed. The new test at 1920 × 1080 covers startup settings, district focus, the six topic cards, portrait size, signature cancellation and enactment, switching to quarter letters, both Venn visits, checkpoint recovery and December cash reports. The clarity suite exercised 40 seeded campaigns and 360 column views. Counts include repeated screens. The previous test uncovered the missing ceasefire message on entering Briefing. Foreign affairs now opens automatically for a war or truce.

The Windows Desktop build pairs a fresh release pack with the same Godot 4.8 x64 runtime as 0.3.2. Both Ink campaign routes passed against the exported pack in Linux headless Godot. A separate run activated only visible response buttons and arrows from the opening scene through the proclamation and the first fuel order. It reached the map in 21 activations, including nine arrows. This tests whether the controls are reachable and does not measure artistic quality, Windows rendering, DPI, native fullscreen or audio playback.

## 0.3.2 evidence

The 0.3.1 baseline passed. A full Bash pass with the new systems covered 27 origins, the December outcomes, reserve recovery, historical imports, the new voting agreement, both payment amounts and 40 seeded campaigns. The new clarity suite checked 337 page instances across representative screens. The separate bounds suite found 522 visible buttons in its routes. Counts include empty layout columns, repeated controls and repeated screen visits. They do not certify the visual design.

The August fixture was generated from tag v0.3.1 with a sale, a repurchase, domestic notes and a transformer installation. The new loader resumes it with 2,569.945M, closes the year and resaves. The engine uses an isolated historical math path for 031.

The first layout pass caught a long Civil protection title. The first exit test found unused paging controls and headless audio playback. Both were corrected. Tests also caught the conversion of saved JSON numbers into integer fields and a test expectation that omitted the machine tools bill’s own Chamber change.

The Windows Desktop preset uses the official 4.8 stable x86_64 release template. The paired PCK loads under Godot on Linux and was exercised with the two Ink campaign routes. This checks exported dependencies and story content. It does not exercise the Windows executable, screen rendering or real audio. No Git remote is configured.

## Historical 0.2.8 checks

- **B2** — the former briefing selected the war message whenever Passage was signed, even after truce. The new read-only dispatch gives truce precedence. The real fleet scene now tests the August resupply report, ceasefire headline, unchanged 195M winter cost for Bond plus Passage, and the absence of the old hostilities line. The standard final outcome checks distinguish victory, defeat and ceasefire.
- **Save continuity** — a synthetic world generated by tag v0.2.7 imported with both quarter closes unchanged (3,384.800M and 2,825.391M), Elena’s meeting preserved and Tarin next. An August checkpoint at 2,696.210M retained the agreement and resumed through a 600M redemption to 1,837.849M. The resumed state saved successfully.
- **Manual drift** — changing 65M to 66M for Port in a temporary manual produced a nonzero handoff check. The explicit table writer restored the expected result. Ordinary verification does not write the manual.
- **Worked examples** — the runner verifies the January posting, interrupted Q1 close, Q3 recovery baseline, hospital forecast and expansion date.

## Recorded run for 0.2.9

Clean baseline 0.2.8 and revised Bash runs passed under Godot 4.8. The revised run reported 1,209 campaign checks, 27 opening combinations, 1,016 economic checks, 548 recovery and narrative checks, 75 family and eligibility checks, 205 council checks, 143 briefing checks, 109 cabinet checks, 207 button bounds checks, 23 dispatch checks, 78 development checks and a 25-policy handoff audit. Legacy tests also passed. PowerShell was not executed.

Five controlled plans using fuel, notes and a bond and skipping emergency draws gave 0, 1, 2, 3 and 3 growth marks respectively for no works, foundry, siding, campus plus lab, and foundry plus siding. This isolates the economic test. It does not measure the win rate. The separate Ink campaign suite reached prosperity with the old industry plan, with the siding and with university plus lab. Both new paths finished with 113 votes. The siding finished at 2,272.631M and campus at 2,115.772M. Both took the Mera accord. The suite also verifies crash, civil war, war victory, defeat and ceasefire.

## 0.3.0 evidence

The 0.2.9 baseline passed before the feature work. A separate v0.2.9 extraction produced an August checkpoint with university, foundry and laboratory funding, 2,734.508M cash and one energy unit. The new loader preserved the 25-file ruleset, two-point recovery and August pause. It closed December at 2,039.899M with Knowledge 3 and Engineering 3 and saved again.

The focused living suite contains 71 checks. It exercises early approval and delayed effects, quarterly recovery, capped readiness, crew and survey trade alternatives, duplicate route protection, checkpoint restore, voluntary heat transport and both family conversations. It uses selected flags to set up isolated scenarios and the real Ink choices for August, the fleet and personal scenes. The naval path orders drives and a mobile battery, accepts the summer mandate, dispatches the battery and holds in October. It obtains two readiness conditions without a final lift. Its first unfunded political strategy did not secure a mandate. The winning test adds the existing tools bill and winter fuel to build support.

The existing state council suite independently plays the three prosperity paths and checks major failure states. Passing these selected routes does not estimate average difficulty for new players.

The final Bash run passed all suites with no logged warnings or errors. Godot 4.8 headless reported 1,321 campaign checks, 27 backgrounds, 1,016 economic checks, 548 recovery checks, 75 family checks, 205 council checks, 151 briefing checks, 109 cabinet checks, 271 button checks, 23 dispatch checks, 78 development checks, 71 living kingdom checks and a successful audit of 29 policies. The historical suites passed as well. PowerShell and rendered Windows UI were not tested.

## 0.3.1 evidence

The 0.3.0 baseline and the revised Bash runner passed under Godot 4.8 standard on Linux. Coverage includes the 27 starting combinations and economic, constitutional, family and diplomatic routes. The runner reported 90 charter checks, 508 button bounds checks and a 39-policy manual audit. Charter coverage includes all ten laws, ownership reversal and monthly cash reconciliation, access to the audit, an alternative protection hearing, all four extra occasions, twelve calendar entries and the maximum earned authority cap. The first compact formatting test caught an unnecessary trailing decimal. The corrected formatter passed. Tests are headless. Desktop typography, Windows PowerShell and a first-time player’s reaction remain unverified.

A separate import from tag v0.3.0 resumed at the August interruption with 2,729.508M, energy 1 and authority 6. It retained the 29-file table, closed December with 2,075.772M and resaved under the original calibration.
