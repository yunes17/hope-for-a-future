# Hope for a Future • 0.2.1

The 2050 campaign now uses quarterly planning with monthly simulation and two interruptible Ink audiences. Read docs/architecture/HYBRID.md for rules and migration. The previous release notes below describe the starting point.

# 2050 crisis

The current scene uses court.gd. It inherits visual helpers from main.gd. The original scene is legacy.tscn. The independent model in sim/crown.gd resolves a four-quarter crisis. A year-end assessment closes the preview. This model is a separate, deliberately compact economy. Future work should reconcile it with the old detailed order planner before extending the campaign.

## Constitutional settlement

The unitary state has one lawmaking Assembly. The king exercises direct executive powers over Crown emergency stores, ports, royal engineers and household records. The cabinet seeks 106 votes for borrowing and supplementary appropriations. The 112-seat coalition opens with 109 reliable votes on this package. The chamber counter modifies that base. The absolute difference between territorial opinions and the difference between faith opinions each reduce the count. Confidence below 106 removes Tal. A defeated cabinet, Tomas at 4 or more and hostile Elin allow a palace coup. Otherwise a funded grid and faith gap no greater than one secure the settlement. These are scenario rules for a fictional charter.

## Ink and state

Godot loads the compiled Ink JSON with InkGD. Each audience starts a fresh knot. Winter, study, spring, summer and autumn are common milestones. Quay and bedside are optional winter calls. Choices converge within each audience. Use GetVar("Authority") for integer values, including 0 or 1 for flags and enacted measures. SetFlag("copy", true) records a boolean. Shift("Elin", 2) adjusts a bounded integer. TriggerDecree("Fuel") calls the same authority, reserve and eligibility checks as the dossier. Bindings are lookahead unsafe. Only use side effects in explicit choice bodies. The winter Fuel offer is guaranteed affordable by the opening state. Add conditional rejection dialogue if moving it later.

State contains flags, opinions, pools, signature dates, news and quarterly ledger rows. Authority starts at four and recovers two to a cap of six. Cash uses integer thousands of crowns. Income 5,000M less operations 4,600M and interest 550M leaves a baseline quarterly gap of 150M. September redeems 600M unless refinanced. Existing obligations can breach the reserve and cost support. New discretionary measures must protect it. This slice does not model a full bond market or a dynamic economy.

## Data

content/council.json maps stable ordinance IDs to arrays in this order. Title, district, underlying problem, advice, quarterly millions, authority cost, duration in quarters (zero through year end), latest enactment quarter, counter changes, headline, optional prerequisite and optional vote threshold. Immediate opinion changes persist. Duration controls cash payments. content/gazette.json contains systemic news. content/lexicon.json supplies the Codex and inline hints. Ink sources and compiled JSON must be kept in sync.

The 2050 save is user://crown2050.json. Only completed scenes are persisted. It is separate from user://reign01.json. A 2027 receipt is never reinterpreted as a 2050 decree. No cross-campaign conversion. Test snapshots are synthetic. The debug inspector can simulate skipped quarters without their audiences for testing.
