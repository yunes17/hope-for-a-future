# The Narrows — Crown & Kingdom
## Master game specification V4 and development plan

**Design revision 4 • Source baseline 0.1.0 • Next playable target 0.2.0 • Godot 4.8 standard / GDScript**

This is the single design reference for an original offline political strategy RPG. The accompanying project is a working one-quarter proof of concept. This document includes the world, rules, first playtest, revised interaction model, engineering backlog and release criteria. No earlier chat or design file is required. Actual development requires the accompanying source or a newer project supplied by the owner.

### Copy this into a new development conversation

> Continue The Narrows from the attached project. Read the V4 development plan first. Inspect the actual code and test status. Preserve the existing art, the king's constitutional role, offline operation and authored choices. Start at the earliest incomplete work package in the release plan. For the original 0.1.0 project, implement B01–B03 as the first increment and test an uninterrupted April–June plus a save/reload in the middle. Continue through B04–B09 if I request the whole 0.2.0 release. Keep the working project runnable, show evidence for every claimed test, update the handoff and return a clean source ZIP. Do not ask me to repeat decisions recorded here. If the repository is newer, reconcile it with this plan before editing.

### Reading order and authority

1. Read the development plan A–H below before coding. It supersedes conflicting examples in the reference chapters. Latest explicit owner decisions take precedence. Preserve unmodified input archives.
2. For gameplay and the story consult §§2–6, 16–23 and 28. For simulation and data consult §§7–15, 24–26, 29 and 31. For quality gates and legacy consult §§27, 30 and 32.
3. Sections 01–32 retain the detailed target specification with corrections. M0–M12 are workstreams. Release versions and B tickets below govern delivery order. A design target, an implemented feature, an automated check and a human playtest are four different things.
4. After each build, update the version, work-package status, test evidence, known defects, save compatibility, unresolved design decisions and the next executable task. Preserve the owner's feedback verbatim. Never reset a saved reign to evade a migration bug.

## A · Product direction and first playtest

The player is the new king of the contemporary fictional Kingdom of Varenna. The constitution is unitary, parliamentary and semi-constitutional. The Crown has powers of its own. Tal and his cabinet need Assembly confidence. Neither side can govern every issue alone. The game has no fixed last year. A king may lose his throne, gain lasting executive powers, live through hostile ministries or pass the kingdom to a successor.

The owner selected a hybrid visual direction. Keep the navy and brass palette, palace painting, serif titles and modern government information panels. Story scenes can use illustrated environments. No runtime AI, online services or improvised orders. Author the dialogue, policy templates and options. The game derives eligibility, cost, votes and consequences from saved state.

**Owner feedback on the working prototype**

> Prologue felt like a questionaire, not informed about decisions q1 felt too short and no immersion good visuals.

|Finding|Design response|How to check it|
|---|---|---|
|Questionnaire feeling|Give each scene a present goal, objects to examine, a person with their own wishes and an exit. Infer personality from conduct.|After the opening, ask the player to describe something they did and a person they remember.|
|Decisions lack context|Show the problem, evidence, affected people, real authority, options, costs over time and conflicting advice.|Before signing, ask what is due now, what remains, who could object and what happens if the king waits.|
|First quarter too short|Allow investigation, negotiation, monthly results and a follow-up response before April.|A new player can spend roughly 15–30 engaged minutes. A returning player can delegate and move faster. Never pad this with timers.|
|Weak immersion|Use callbacks tied to real contracts, personal memory, limited knowledge and unmet expectations.|By April a player can explain a human consequence, an institutional limit and a choice they would reconsider.|
|Visuals liked|Keep the identity. Fix readability, scrolling, review navigation and focus early.|Check the owner's 820×495 embedded view as well as a 1280×720 standalone window. Leave the full visual overhaul to 0.7.|

Use an initial effort split of 40% simulation, 25% decision and consequence handling, 15% institutions and characters, 15% authored scenes and 5% visual polish. These are planning weights. Reassess after playtesting. Build one convincing chain from a bedside socket to an Assembly deadline before scaling content.

## B · Current repository and known gaps

Baseline was imported and exercised with Godot 4.8 stable. The owner reached the April screen in the Windows editor. The archive contains the original executable logic, art, development notes, fonts, license notices and tests. Launch by importing project.godot and pressing F5.

|Existing location|What is present|First safe change|
|---|---|---|
|project.godot, main.tscn|One root Control, 1360×820 logical canvas|Retain project identity so existing user files remain discoverable.|
|main.gd|Menu, 15 prompts including the address, desk and review in one script. The closed flag hides proposals.|Keep the menu. Extract a desk presenter and make active phase determine navigation.|
|content/kingdom.json|Indexed answers, six cabinet entries and 14 opening order arrays|Freeze a legacy answer mapping. Add named definitions using stable IDs. Never change the meaning of a saved array index.|
|sim/reign.gd|A single RefCounted model validates a package, posts three fixed months, closes permanently and writes prose reminders.|Keep the original behavior under fixtures. Introduce a clock, dated contracts, immutable receipts, separate queries and state validation.|
|tests/run.gd|Headless scene checks, fixtures, save round trip and 16,384 order subsets with required concessions accepted|Keep 1,486 accepted subsets for the legacy case. Add independent expected outcomes. Comparing preview to resolve alone cannot catch a shared error.|
|user://reign01.json|One local schema-1 manual save, unsigned or closed|Treat as read-only input. No player's actual save is contained in the project archive.|

The baseline does not include a playable Q2, actual delayed obligations, parliamentary simulation, a fully staged prologue, economic actors, a production map or a dynasty engine. The archive shows a dated receipt for only the current prototype quarter. Ministers mostly provide fixed commentary. The prologue primarily records answers. Treat an older README describing a single quarter as correct for 0.1.0 only.

### Reproducible baseline check

Run from the directory containing project.godot. Substitute the local Godot 4.8 executable path if necessary.

```sh
godot --version
godot --headless --import
godot --headless --script tests/run.gd
```

Baseline observed during this handoff: 1,486 legal subsets and zero reported failures. Check for engine errors in the log even if the exit status is zero. Headless results say nothing about player comprehension, visual clipping on a real desktop or pacing.

## C · The revised quarterly loop

**Every quarter asks what deserves the king's attention.** The clock belongs to the simulation. Reading and asking questions are free. A formal engagement occupies a dated slot. Personal attendance and government staff are separate resources. The player may read a summary and delegate routine work without losing access to the underlying papers.

|Phase|Player experience|Simulation action|
|---|---|---|
|Morning correspondence|Read a personal letter, a verified change, a rumor and the next deadline.|Produce a viewer-filtered snapshot. Restore unfinished business.|
|Prime minister's audience|Ask Tal what his coalition needs, which bill might fail or what he wants from the Crown.|Reveal authorized facts. Bargains create drafts.|
|Council|Invite a dissenting view or commission a narrower report. Skip to minutes.|Apply no benefits for opening a screen. Reserve effort only for a confirmed assignment.|
|Dossiers and agenda|Compare alternatives, propose revised terms, select an envoy or delay.|Validate the legal route, staffing, dates, fund availability and mutual exclusions.|
|Review and sign|Confirm a dated package or advance with no new orders.|Lock the accepted versions. Snapshot the plan and save a recovery point.|
|Month one|Observe actual costs, responses and work delivered.|Post dated flows and open a meaningful follow-up when triggered.|
|Month two|Hear an objection, review new information or return to private correspondence.|Allow a scoped response. Never rewrite January using February knowledge.|
|Month three|Receive project verification, votes and reports. Resolve urgent business.|Complete the monthly pipeline and once-only quarter review.|
|Close and reopen|Read causes, unmet commitments, one human consequence and the new agenda.|Archive closed quarter, preserve obligations, reset renewable capacity and open the next quarter.|

Default first campaign pauses at meaningful monthly developments. Offer **Continue to next matter** and **Run to quarter end**. Both use the same scheduler and stop for mandatory decisions. An unremarkable month produces a short receipt. No requirement to click through empty meetings. Options that would bind the Crown require review. A private reply can close immediately. A scene may be revisited for information without repeated staff grants, relationship changes or clock advancement.

**State machine**

```text
SETUP → BRIEFING → PLANNING ⇄ REVIEW → SIGNED → MONTH_STEP
                                   MONTH_STEP → PENDING_RESPONSE → MONTH_STEP
                                   MONTH_STEP → MONTH_REPORT → next MONTH_STEP
                                   third MONTH_REPORT → QUARTER_CLOSE → BRIEFING
                                   QUARTER_CLOSE → LEGACY → continue or end
```

Persist current stage, active case, effective month and the next unexecuted operation. A queued response can only affect the unpaid, unperformed portion of a contract under its amendment clause. Return focus to the initiating dossier. Show why time did or did not move.

## D · Playable story and decision design

### Replacing the questionnaire

The Q1–Q12 labels in §3 are internal writing references. Remove the numbered sequence and automatic march through questions from the full play route. No progress bar revealing a personality test. Scenes open on a problem with two or more possible approaches. A player can leave without exhausting every object. Retain an abbreviated route and literal identity confirmation. No answer yields an invented biography.

**One finished scene design — Outside Mara's study, winter 2009**

> The finance minister comes out of the study with his coat over his arm. He passes you twice, the second time to collect the gloves he left on the radiator.
>
> On the television, a woman at the front of a bank queue holds a little boy up to the window. Mara turns the sound down. “I know what the bank sent me. I'd like to know what she was told.”

|Action|Response|Durable effect|
|---|---|---|
|Turn up the television|A branch spokesman says deposits are safe. A handwritten notice behind him says withdrawals have stopped.|Learn that account safety and access are separate claims. Retain a dated broadcast.|
|Ask to see the file|Mara slides over the public statement but keeps the depositor list face down.|Read a dated liquidity estimate. Respecting privacy can be witnessed. No access to names.|
|Ask the minister back|He admits the branch needs instructions before opening tomorrow.|Offer a signed request for a plain-language notice. The minister can later remember who asked.|
|Sit beside Mara|She asks if the heir remembers the old radio. If that memory is absent, she asks for tea.|A private moment. No automatic trust or personality reward.|
|Leave the room|The evening continues with only the evidence actually seen.|No penalty. No false recollection.|

Close by choosing to ask for public clarification, arrange a private inquiry, or let Mara handle it. Produce a single authored memory. A later Meridian hearing can refer to the broadcast only if learned. If Q3 describes the following morning, date it accordingly. For 0.2 build this short encounter and one contextual callback. The reusable scene editor and complete eight-scene prologue arrive in 0.4.

### A full decision dossier — I01 / Venn electrical modernization

> Leda has marked the only backed-up socket on the ward with red tape. The electrical inspector has signed off the equipment list. The bank has given Rell Works until Friday to confirm the order. The Greens want to know when the first crew will arrive.

**Known facts.** Energy sponsors. The king authorizes, Energy countersigns, Finance verifies appropriation and the province has issued a permit. The coalition deadline is September 2027. A quote deadline affects the quote alone. It never silently moves the coalition deadline. Show the weekday line only with a real expiring quote.

|Question|What appears before commitment|
|---|---|
|How much now?|150M deposit and three staff units. Total authorization 600M.|
|What remains?|150M per completed work unit for three more quarters. Maintenance begins at 12M per operating quarter, equivalent to 48M annually.|
|When does it help?|Earliest operation Q1 2028 after three deliveries and a successful test if signed in January. Signing alone adds zero power.|
|What could go wrong?|Freight or crew shortage, a disputed invoice or cost overrun. A missed delivery postpones the corresponding payment.|
|What if I wait?|No immediate contract payment. Hospital backup remains fragile. After September the coalition can demand a cure unless an extension is signed.|
|What else competes for cash?|600M principal due in September. Show each monthly cash low point and any reliance on further financing.|
|Who benefits and who objects?|Venn households, the hospital and inland manufacturers benefit from reliable service. Finance wants a financing plan. The contractor objects to disclosure.|
|What is still uncertain?|The date of operational testing and the contractor's delivery performance. List evidence date and any available inspection.|

Energy says, “We have a replacement transformer. We don't have a second working one if this fails.” Finance replies, “I can cover the deposit. Tell me what you intend to pay September's creditors with.” Tal says, “I promised them a contract. The ward needs electricity. Those are two different deadlines.”

|Code|Response and implementation|
|---|---|
|I01.A|Approve the standard contract. Use the existing I01 transaction exactly once.|
|I01.B|Ask for a smaller scope. Energy returns a separate quote for approval after one month. No authorization yet.|
|I01.C|Propose phased delivery. A counteroffer must state changed dates and price. Approval expires if terms change.|
|I01.D|Ask Finance for a monthly comparison. A one-staff formal analysis may use the biography waiver. Reading an existing report is free.|
|I01.E|Request an independent review of the tender. Open an inquiry with an evidence requirement. No automatic finding of corruption.|
|I01.F|Explore external financing. Link a separate signed instrument before counting proceeds.|
|I01.G|Defer to a chosen month and pin the September deadline. Deferral does not renegotiate the pledge.|
|I01.H|Decline with a recorded reason, retain responsibility for existing promises and allow a later revised proposal.|
|I01.I|Summon Energy. Obtain a technical assessment, propose a compromise or end the meeting. No automatic approval.|

For 0.2 implement A, D, G, H and I. Include B, C, E and F in the later workbench. Hide unimplemented actions. Dossiers for routine actions can be concise. Every one of the original 14 needs a problem, legal route, immediate and later cost, timeline, human impact, uncertainty, source and consequences of waiting. Compare only genuinely different options. Never reveal secret outcome scores.

### The first quarter as a test campaign

January opens with the ward letter. Tal asks whether he may use the king's words in the chamber. The king can back the pledge, insist on a hearing, or leave sponsorship with the cabinet. Labor wants the clinic exemption if a freeze is proposed. Finance offers an eight-quarter forecast. Put revised terms back in review before signing.

In February, if I01 is signed, show the deposit receipt and a shipping notice. A conflicting claim about completion can be corrected by requesting the manifest. If no signature, the ward asks about temporary power. An eligible new D01 order may be made for the remaining period at its quoted full emergency fee. Never bill a prior D01 twice. If both were handled, allow a quiet family scene instead. A Sela offer or a Mera request gives the player a diplomatic opportunity with real expiry dates.

In March, invite Elin to a visit, accept her refusal or ask the ward first. A hearing promised in the address receives a dated April appointment. Deliver Leda's letter using observed service, deposits and the selected home memory. Give separate receipts for what the Crown promised, what the ministry signed and what was built. Open April with the next payment and the supplier deadline visible.

A player who passed the entire quarter still receives a balanced ledger and believable independent activity. A successful government receives opportunities and routine business. A player who skips scenes must see equivalent essential facts in the minutes.

## E · Build 0.2.0 in nine testable increments

Dependencies run B01 → B02 → B03 → B04. B05 and B06 build on B04. B07 needs both. B08 integrates the complete loop. B09 is the release gate. Each increment should leave the project runnable. Existing saves remain untouched. A developer taking only the first increment should finish B01–B03, deliver a playable Q2 build labeled development preview and state what remains.

|ID|Implementation and likely files|Exit evidence|
|---|---|---|
|B01 Freeze baseline|Copy the current source, pin the Godot version, preserve legacy answer mapping, write a fixture factory for the three reference packages and an interrupted draft. Keep the existing tests.|Baseline commands pass. Capture inputs, expected receipts and legacy save samples generated with fictional names.|
|B02 Clock and transition|Introduce sim/calendar.gd, sim/session.gd and sim/month_step.gd. Keep Reign as a compatibility entry point. Replace permanent closed with campaign phase, absolute month and historical quarter ID. Extract date and navigation rendering from main.gd.|March advances to April, December to January. Review can be canceled. A duplicate confirm cannot post twice. Q2 is playable.|
|B03 Obligations and saves|Implement sim/ledger.gd, sim/obligations.gd, io/save_store.gd and io/migrate_v1.gd. Store dated principal, interest, project invoices, subsidies, permits and expiry. Read prior saves into a new slot.|Load a legacy draft and closed run. Save in May and replay to June. Compare balances, next invoices, receipts and draw states to uninterrupted play.|
|B04 Decision register|Add sim/orders.gd, sim/case_log.gd, sim/authority.gd and content/orders.json. Move hardcoded outcomes to typed handlers. Retain readable codes and versioned original terms.|Every card supports preview, rejection and an auditable receipt. Superseded terms require new consent. Pins survive reload.|
|B05 Continuous economy|Add sim/forecast.gd, sim/projects.gd, sim/debt.gd and sim/policy_effects.gd. Apply the compact rules below. Show the next eight quarters and expose minimum monthly cash.|Loan service, payroll savings, supply premiums, maturity, arrears and project commissioning work through t13. Monthly cash and debt reconcile.|
|B06 Event scheduler|Create sim/events.gd and content/opening_events.json. Schedule scoped decisions by stage and month. Record consumed IDs and available facts. Validate pending replies on resume.|An urgent event pauses exactly once. No duplicate cost on resume. A quiet period can advance without filler.|
|B07 Interface and narrative|Create reusable views for dossier, audience, quarter report and register. Keep current menu. Stage the bank memory, Tal, cabinet disagreement, February follow-up, Elin and letter. Give every proposal a context summary.|A player can investigate, counter, defer, sign, inspect consequences and continue into April. All essential facts available via text.|
|B08 Coverage and persistence|Make recurring actions conditional. Replace one-off proposals after adoption. Add three manual slots, three rotating quarter autosaves and one pending checkpoint per campaign. Add serviceable continuation options for debt and grid shortfalls.|Reach 20 quarters without stranded dates or reuse of completed events. Recover from a damaged latest autosave. Manual saves never overwritten by autosave.|
|B09 Package and playtest|Update docs, run the test matrix, remove generated cache files, extract a fresh ZIP, reimport, retest and collect player findings.|Return a source ZIP, status, constraints, test log and migration instructions. Only call it 0.2.0 when B01–B08 satisfy the gates.|

### Implementation contracts

Use typed GDScript with stable string IDs. Store all money in integer thousands. Treat accepted terms and historical facts as immutable. Keep the UI free of direct financial or political assignments.

```text
CampaignSession.query(viewer, page) → filtered projection
Planner.preview(snapshot, draft) → costs, authority, low cash, conflicts, expired terms
Session.confirm(draft_id, revision, request_id) → committed plan or reason list
Clock.advance_to_boundary() → month report, pending response, quarterly close or ending
Session.answer(instance_id, choice_id, request_id) → receipt and next stage
Ledger.post(group_id, lines) → balanced batch or error
CaseLog.timeline(case_id, viewer, as_of) → ordered visible records
SaveStore.write(slot, revision) → verified generation or failure
```

Use campaign ID + decision ID + installment number as the posting key. A resumed command must return the recorded receipt. An amended contract creates a new version and explicitly carries paid installments forward. Store work verification separately from cash. If a supplier fails, do not collect the installment or create capacity. If the state owes for completed work, retain the payable even when cash runs out.

```json
{
  "schema": 2,
  "campaign_id": "fixture-venn",
  "revision": 7,
  "month": 4,
  "phase": "PLANNING",
  "next_stage": "validate",
  "obligation": {
    "id": "venn-01-work-1",
    "source_version": "grid-01-v1",
    "due_month": 4,
    "amount_thousands": 150000,
    "condition": "crew_and_freight_verified",
    "status": "scheduled"
  }
}
```

The example is a fragment. A full checkpoint also holds world, biography, appointments, treaties, pending response, order list, credits, the next unconsumed event, RNG streams, content manifest, fingerprints and receipt indexes. Keep business time independent of frame rate. Run save tests in isolated paths.

### How to migrate the existing game

- Validate schema, name, known codes, answer indexes, consent, amounts, unique IDs, month count and totals before importing. Refuse malformed input safely. Show a recoverable error; never reset to a new game silently.
- For an open version-1 save, load January 2027 planning with the exact draft and marked concessions. Use the frozen original question ID mapping. Preserve skipped answers. Require review for changed terms.
- For a closed version-1 save copy the historical journal, three posted months, cash, principal and existing effects. Open April 2027 at month 4. Clear active orders. Rebuild future obligations from recognized old order IDs and their signed rules. Never infer a second booking from prose reminders. A missing new biography value is unknown. A new scenario default must be tagged as introduced during migration.
- Preserve the old meaning of E02 with the clinic concession, P02 publication and R01 declaration. Use P01 as 60 units for eight quarters at 90M incremental quarterly cost. Migrate protected D01 as expired. E01 proceeds are already in closing cash. Add future coupon and principal only.
- If records disagree with the old ledger, keep the original and provide a diagnostic report. Write a second-generation save to a new file, reload it, compare normalized authoritative values and mark the source fingerprint imported. Reimport into a fresh branch only on explicit request.

### Post-prototype economy and decision schedule

Until the sector model ships, use a transparent compact economy in which payroll, benefits, debt service, financing, energy supply, contract delivery and tax decisions affect actual cash. Keep the §7 opening revenue baseline and ordinary costs fixed in regression fixtures. Do not present static indicators as calculated simulation. Introduce only one authoritative producer for each number as full systems replace compact ones.

|Opening decision|What must happen after Q1|
|---|---|
|I01|Schedule three conditional work invoices of 150M. Passing the final test makes capacity and 12M maintenance effective the following quarter.|
|G01|Expire the temporary credit. Renewal requires an explicit new order. One receipt per beneficiary cohort and period.|
|E01|Charge 16.8M on the 600M notes per quarter beginning t2. Redeem 600M at t13, with final interest before redemption. Require new authorization to reissue.|
|E02|Apply the accepted clinic concession for t2 and t3. Each saves 40M, administration falls by 3 once during the freeze. Restore once at t4.|
|P01 / P02|Charge the signing fee once. Sela covers t3–10 at 90M extra quarterly. Oris covers 40 units t3–6 at 70M extra. Show residual needs and renewal dates.|
|H01 / N01|Schedule Mera talks and publish only observed corroboration. A failed verification leaves a visible gap.|
|O01|Replace the Greens deadline with t5 exactly once. Avoid applying the missed t3 penalty.|
|L01|Committee at t2, recorded vote t3. Use explicit interim bloc positions until the full chamber simulation. No policy benefits before passage.|
|S01|Carry repaired equipment. The biographical bonus applies once to the eligible job. Offer new maintenance only when there is a new need.|
|M01|Retain the disclosure record. Allow examination of a specific future invoice, never grant the original reputation gain again.|
|R01|Reserve a crew in t2 and release it after its assignment. Preserve the minister's reaction.|
|D01|Expire after its authorized quarter. Never manufacture energy. Record both the hospital service and displaced use.|

When a maturity approaches offer repayment, refinancing, authorized credit or restructuring. If mandatory bills exceed available cash, allow emergency review and a lawful arrears path even when the protected floor prevents discretionary purchases. Do not soft-lock the campaign. Routine menus must include financial review, public services, maintenance, delegation, a meeting and a no-new-orders path, filtered by current law and need.

### Numerical fixtures in millions of crowns

1. Opening cash 2800 + receipts 5000 − operations 4600 − interest 810.2 = 2389.8. The reserve of 1500 is a constraint, never an expense.
2. I01 + G01 + P01 closes at 2079.8. One verified April delivery and otherwise frozen flows produce 1519.6 at June close. With no delivery the balance is 1669.6 and one installment remains delayed. These tests require one qualified crew and sufficient freight on the success path.
3. I01 + E01 + P01 closes at 2799.8. With April delivery and the new coupon, June closes at 2222.8. The difference versus fixture 2 includes replacing the 120 credit as well as new debt.
4. A reconstruction of the owner's screenshot uses L01 + E02 + P01. It closes at 2334.8 in March. Payroll relief alone gives 1964.6 in June. Under frozen flows and no added orders, September's pre-intervention projection is 904.4 after payroll relief, Sela premium and 600 principal. Show the 595.6 gap to the floor in advance. Do not assume this was the owner's complete actual save.
5. No invoice, financing receipt or promise posts again on reload. Under the fixed tests, disable private market shifts, credit draws and automatic transfers until the test explicitly invokes them. Use a separate test to prove those ordinary protections work.

## F · Roadmap to a finished game

Release gates describe work to schedule. No calendar date is promised. Finish each playable increment before scaling the next. When time is tight, reduce the number of illustrated scenes and foreign records before compromising accounting, state continuity or meaningful decisions.

|Release|Build, dependencies and exit test|
|---|---|
|0.2 • A living quarter|B01–B09. Reach April with an informed decision and a consequence. Continue the same reign through later years with compact systems.|
|0.3 • Governing with Tal|Build on case IDs and authority checks. Implement parliamentary arithmetic, five Civic factions, minister competence, trust and grievance, coalition withdrawal, royal agenda, courts, Charter amendments and elections. Test Tal losing office while the king remains and a lawful second assent.|
|0.4 • Lives at court|Build on relationship edges and interrupt scheduling. Complete eight-scene prologue, branching meetings, family privacy, witness memory, biography, structured counteroffers and personal callbacks. Two contrasting life histories must produce different later conversations without forced decisions.|
|0.5 • A working economy|Use the journal and physical delivery contracts. Implement firms, employment, banking, 19 sector children, inventory, price baskets, FX, taxes, service funding and independent GDP reconciliation. Replay a power shock and trace it to a household and branch loan without double counting.|
|0.6 • The world beyond Venn|Start with the 12-district reference network, then the 36-province map, routes, foreign actor tiers, treaties, intelligence, strategic defense, limited war, settlement and reconstruction. Confirm foreign initiative when the king takes no action.|
|0.7 • Presentation|Replace prototype panels incrementally. Commission original portraits, environments, accessible charts and sound, add settings, fullscreen and scalable text. Preserve keyboard alternatives. Test small embedded and large standalone displays.|
|0.8 • A reign and its consequences|Complete long-term content, education, succession, regency, alternate constitutional routes, war and coup warnings, epilogues and dynasty continuation. Test every ending and at least one prevention path per avoidable outcome.|
|0.9 • Tools and validation|Finish scenario editor, pack conflict reports, localization checks, simulation bots, accessibility review, long-run profiling and version migrations. Balance multiple policy styles using matched seeds.|
|1.0 • Offline release|Freeze scenario and schema. Verify clean Windows export, licenses, save recovery and older supported saves. Play a full first term, a peaceful succession and a forced loss of office on release builds. Ship source, distributable, instructions, change log and known issues.|

### Delivery cadence

A solo developer can own all roles. Work in small tested batches. First create the state change and a failing example. Then expose it in a usable screen, add authored consequences, test save/resume, and only then expand content. Give the owner an installable project at the end of every playable increment. Keep a last working archive separate. After two increments estimate remaining effort from actual time, new defects, content throughput and regression work. Avoid writing hundreds of scenes ahead of the tools.

**Critical dependencies.** State identity precedes save migration. A dated ledger precedes banks, trade and borrowing. Typed obligations precede negotiations and promises. Observations precede rumors and character knowledge. Verified deliveries precede industrial capacity. A political office must be separate from its occupant before succession and elections. Stable IDs precede a public editor. A usable scene runner precedes a full script library.

**High-risk cuts.** If simulation throughput is low, profile and cache aggregates before considering a native extension. If scale strains content, keep distant states at lower detail. If the prologue feels slow, allow scenes to end earlier. If the king feels powerless, surface lawful alternatives, mediation and delegated work. If balance collapses, inspect the transaction and cause logs before changing coefficients. Keep tests for every corrected regression.

## G · Quality gates and playtest script

- Unit tests cover exact monthly residuals, signed authority, forecast purity, effect stacking, contract maturity, vote thresholds, relationship direction, date arithmetic and objective streaks.
- Integration tests run a complete Q1, a pause in February, a May reload, a September shortfall, a delayed grid and an alternative supplier. Save at each boundary and compare final serialized business state and receipts.
- Property tests generate legal and conflicting plans. Compare independent accounting identities. Assert inventory conservation, unique seats, legal signers, monotonically ordered event IDs, no hidden facts in projections and no negative cash without an explicit liability.
- Content lint catches missing lines, inaccessible choices, incompatible witnesses, repeated benefits, mandatory dead ends and branch loops with no exit. A fallback must still explain how to progress.
- Manual tests check actual input, scroll-wheel and keyboard navigation, names with non-Latin characters, the smallest supported window, high DPI, clipping, interrupted saves and the Windows export. Keep a screenshot of a dossier, a report and a warning alongside the test log where permitted.
- Playtest with fresh and returning players. Observe before explaining. Record path, approximate time, points of confusion, missed information, choices made and one line remembered. Ask “What can you do as king that Tal cannot?”, “What happens if you wait?”, “Which promise did you make?” and “What changed for the hospital?” If players cannot answer, revise presentation and causality before adding more content.

Release evidence must distinguish passed, failed, skipped and untested checks. A green test run is insufficient evidence of immersion. A script can check a line was visible. Only playtesting can establish how it felt.

## H · Handoff record to update after each delivery

|Field|At this handoff|
|---|---|
|Current runnable version|0.1.0, first-quarter preview. No 0.2 gameplay code in this handoff.|
|Current design|V4, owner-approved premise and requested improvements. Numerical tuning, delivery order and new authored examples are provisional.|
|Next action|B01–B03. Preserve fixtures, add time and obligations, migrate drafts and closed saves.|
|Blockers|No known design blocker. Real owner save unavailable, validate against generated samples first.|
|Evidence|Godot 4.8 baseline suite. Windows playtest screenshots show April and the menu. New gates remain future tests.|
|Files to keep current|README, implementation status, known issues, change log, technical handoff, test report and this record.|
|Next feedback request|Ask whether the first quarter felt inhabited, what the king understood before signing and whether the debt warning was timely.|

Use the remainder as the integrated game reference. When an implementation detail is missing, choose a reversible default, document it and test it. Avoid silent retcons to the kingdom, player history or signed terms.

---


## 01 · How to use this document

Give this file to a developer with the current repository and the desired milestone. It contains the starting assumptions required even if the original V4 game-master prompt and previous conversations are unavailable. Inspect existing work first. Report implemented, partial and missing features separately. This document describes a target game. No executable or finished dialogue library is implied.

**Player-approved constraints.** One contemporary fictional country. The new king of a unitary parliamentary semi-constitutional monarchy. His history and evolving personality emerge from conversation. An open-ended campaign with conditional exits including military defeat, a coup and full authority. Equal weight for narrative and deep simulation. Detailed sectoral macroeconomics, strategic war, logistics, procurement and a province map. Realistic, challenging, fair play. Start with one expandable scenario. Godot, offline single player, authored coded choices, no runtime AI.

**Design defaults.** All proper names, geography, calendar, figures, formulas, UI, thresholds and political arrangements below are original working decisions. Tune coefficients through playtests. Treat accounting identities, information boundaries and player consent as invariants. Later explicit player decisions supersede these defaults. Record changes with version, affected saves and regression cases.

**Reference reading guide.** For the playable prologue see §3, relationship rules §6, Charter and agenda §28, monthly economy §29, decision lifecycle §31 and acceptance checks §§27 and 32. The compact scenario uses twelve parent areas only as a test projection. All production systems use the same 36 province IDs, with the older district totals derived from those records. In a full campaign a district-wide order resolves to its declared site or all eligible children once. Never pay or produce at both levels.

**Scope.** The twelve-area opening fixture and production subdivision describe the same territory. Royal powers in §28, the processing schedule in §29 and royal ending qualifications in §30 govern every profile. All other quarterly values are totals. Parliamentary support, party leadership and elections belong to the elected ministry. The king is politically unaffiliated.

**Navigation.** §§2–7 define play, people and geography. §§8–17 define processing and formulas. §§18–22 contain playable content, ongoing stories and endings. §§23–27 cover interface, implementation and tests. §§28–30 extend the core rules for the Crown, full economy and production. §31 defines decision history and replay. §32 adds acceptance tests. Read §§28–32 before changing the project.

## 02 · The player experience

You are the newly acceded King of Varenna. Prime Minister Iven Tal has a six-seat majority and a promise to keep. A ferry electrician knows whether the clinic has backup power. Your finance minister knows when the bonds mature. Neither knows whether the coalition will survive the price of keeping both promises.

Each quarter opens on a concrete human moment. Read the consequences of prior orders, distinguish external causes, examine three short reports (street, elite and foreign), review deadlines, consult six ministers, inspect the ledger and assemble orders. See projected commitments and legal obstacles before signing. Review and sign a plan. Advance through three monthly checkpoints with scoped responses as described in C. A quiet quarter and an empty order list are valid.

Offer 10–18 relevant options when enough exist. Keep viable proposals across turns with unchanged IDs, show revised terms, archive obsolete ones with reasons. Give every order a receipt. Separate the player’s intentions, the institutions’ decisions and the eventual impact. A victory may cost votes. Competent preparation can prevent an entire crisis.

**Time.** Turn 1 is January–March 2027. Year = 2027 + floor((t−1)/4), quarter = 1 + ((t−1) mod 4). No date ends play. Parliamentary elections recur every 16 quarters from the last general election. A term belongs to the governing coalition. The king reigns across cabinets. Record years on the throne separately from ministry tenure. Replace retiring NPCs from authored role pools with unique IDs and distinct biographies.

## 03 · The night before the first address

New Campaign → The Narrows → identity → palace kitchen and playable memories → read your story → objectives → morning dossier. Name the fictional leader (1–40 visible characters after trimming, Unicode, escape markup). Optional separate form of address, age 36–72, portrait and pronouns. Default King Sam of House Arven, 46, addressed as “Your Majesty”. Tal heads Civic Renewal. The king has no party affiliation. Identity fields never affect aptitude. No real personal information is required.

**Opening direction.** One question at a time. Let a player think, revise or leave something unsaid. No personality names, classes, skill bars, color-coded morality, archetype assignment or results quiz during setup. A player can make a generous choice in private, a calculating bargain in public and later change their mind. Everyone in this conversation has a life beyond the player.

> The last mourners have gone home. Someone has folded the paper tablecloth around the crumbs and left the cake knife inside it. Your cousin and oldest friend Ren Fal is trying to free the knife without getting icing on a sleeve.
>
> “They sent over your official biography. You apparently spent your entire childhood preparing for public service.”
>
> Ren turns the page. “Wasn't there a summer when all you wanted was to fix radios?”

Answers below are authored lines the player may say. The next line should acknowledge the actual reply. The text after each arrow is private design data. Display only speech, scene and natural follow-up. Use the leader's age to place childhood and apprenticeship. In 2009 the youngest king turns 18 or is already an adult. Ren is the child of Mara’s younger brother and grew up visiting the royal household. Where a childhood story is unfamiliar, Ren asks rather than claiming to remember it.

Mara spent part of each year away from the capital with her children. Q1 selects a place where the heir spent those months, including the cooperative run by a relative by marriage. The heir's work was a supervised public service placement. The interviewer never implies that the royal family had to live on a shopkeeper's income.

**Before Ren opens the biography.** “They've put her chair at the head of the table tomorrow. Should I have it moved?”

- “Leave it for tonight.” → The chair is there at dawn. The king decides then where to sit.
- “Move it to the little library. She used to read there.” → Return to it when the first grandchild visits or a family letter arrives.
- “Ask my sister. She hasn't been asked about anything this week.” → Princess Elin arranges the room and later asks for a say in her own official duties.

No score. This is the first decision of the reign. Allow silence and revisit. Do not prescribe how the player feels about Mara.

### Eight scenes before the oath

Play 15–30 minutes of memories intercut with the kitchen. Open on the chair. The prompts below are a line library, distributed across these scenes. Where a question mentions an earlier episode, use it as Ren's introduction and cut to that episode. Resolve it once. Offer a shortened route via the chair, family, Q4, Q5, Q9 and address. All other memories remain unspecified. A player can return to an unfinished scene before confirmation.

|Scene|Place and speaker|Consequential choice and later echo|
|---|---|---|
|I • Home|Mara reaches for a radio dial. Q1 chooses the remembered place.|She offers to let the child speak on a local programme. Speak, pass the microphone to another child or listen. Play the surviving tape at the jubilee only if it exists.|
|II • The tutor|At 16, tutor Esra gives two contradictory newspaper accounts. Q2 sets the evening activity.|Ask for the underlying figures, hear both authors or write a provisional account. Esra retains the marked page and can later send it back.|
|III • The heir|First supervised placement, Q4. Mara brings the Isel file below.|A dated recommendation survives. The cabinet makes the historical decision.|
|IV • The signature|Q5 follows the placement. Q3 appears as a separate dated 2009 flashback.|A witness can later challenge the palace account. Never merge different periods into a fabricated incident.|
|V • A private life|Make family history explicit with Elin. Q6 returns to Ren's departure.|Write lawful relationships and permissions before composing any dialogue involving children.|
|VI • Last winter|Mara asks for help finishing a letter. Q7 and Q8 emerge through trustee minutes and a visitor's recollection.|Choose to finish it together, leave the draft with her or ask the intended recipient to visit. Only a delivered letter can be cited as an assurance.|
|VII • Accession|Ren asks Q9–12 over cake. Echo exactly one answer from earlier.|Close on the knife and the empty chair. Show an editable biography and obligations.|
|VIII • The first address|Tal hands over the speech minutes before broadcast.|Select the public wording. Only confirmed words enter the archive.|

**Isel, during the heir's first posting**

> “Seven thousand people,” your mother says, placing the file between your plates. “That's how many work at the yards. The minister says he can build something better for less than it would cost to keep them open.”
>
> You turn a page. Someone has underlined the cost of closing the yard. The space beside it is blank.
>
> “What would you ask him tomorrow?”

Offer “Why are the yards losing money?” (request accounts), “Who has spoken to the workers?” (invite testimony), “What could we build on the site?” (conversion study), “Which ships would we be unable to repair?” (strategic review), or “Could I have a day to read this?” (defer). At accession one dry dock remains active in every history. The archived document and witness depend on the answer. When a new ferry tender reaches Isel, let the player defend or revise the old recommendation. If the player deferred, preserve the unanswered question. Never imply the heir personally closed a yard.

**Elin and the guest list**

> “The chamberlain has seated us alphabetically,” Elin says. “Apparently that's the only arrangement nobody can interpret as a statement.” She pulls a pencil from her hair. “Who do you want beside you?”

First ask how the king describes his present partnership, then whether he has children. Offer single, partnered, separated or widowed, with a name and preferred official role where applicable. Ask separately about Lina, Teo, both or neither, restricted by chronology in §28. Confirm family facts in plain language before the seating choice. A parent can come alone. A child can prefer a quiet breakfast upstairs. Seating, photographs and affection never set legal parentage.

### Reading character over a lifetime

The four dimensions below govern the first conversation. Eight more develop when the player acts. Every dimension uses the same evidence and annual review rules. The opening profile uses only Q5–12. The complete journal updates once consistent conduct emerges. Give one evidence point toward the indicated pole per distinct witnessed decision. Repeated clicks and identical automated renewals count once per issue.

|Dimension|Positive behavior|Negative behavior|
|---|---|---|
|Tempo|Seek a second assessment before committing|Decide on the first adequate brief|
|Expression|Name a feeling in conversation|Keep feelings private|
|Principle|Hold to a declared principle at a cost|Accept an explicit compromise|
|Risk|Choose a funded experiment with uncertain returns|Select a protected fallback|
|Authority|Refer a dispute to an independent institution|Exercise a lawful personal prerogative|
|Conflict|Invite mediation|Contest a position openly|
|Responsibility|Delegate with a mandate|Supervise personally|
|Horizon|Protect future capacity during a squeeze|Prioritize immediate relief|

Consultation concerns whose judgment is sought. Delegation concerns who executes. Attachment concerns a relationship. Expression concerns what is said aloud. Keep them independent. For the mature journal name up to two well-supported tendencies in prose and a contrary example. Extra dimensions affect dialogue, not additional action allowances. Keep one approach per quarter. Silence is never a negative observation. Witnesses see their own evidence set.


**First address.** Tal asks for a line on the grid. “My mother gave her word. The cabinet will bring the contract to the chamber.” creates a public sponsorship pledge by t2. “The hospital will publish its own account of what it needs.” triggers an independent needs hearing. “Tonight we remember the dead. The government will speak tomorrow.” leaves the existing cabinet promise intact. Give each its own press response. No speech funds construction.

### Dialogue library

**Q1 · “What did home sound like when you were small?”**

- “The first ferry. Our kitchen window rattled when it backed out.” → Cavo, 12. Keep the ferry timetable. Olin knows the old route.
- “My aunt counting the till at her cooperative after the shop shut.” → Daran, 06. Keep a paper ledger. Sami used to run errands there.
- “The radio on the kitchen shelf. In Venn it was the last thing we turned off.” → Venn, 02. Keep a radio. Leda remembers the repair stall.
- “Mother took us on every tour. I remember packing tape better than any house.” → Lyr, 10, first settled address. Keep a dented tin. Ren remembers helping unpack years later.

Each grants +3 trust in that province and one invitation to visit, with an expectation to disclose local interests in a tender. No economic or ideological judgment follows from origin.

**Q2 · “When you finally had a choice, what did you spend your evenings learning?”**

- “Bookkeeping. I liked the moment a missing coin turned up.” → Once per year ask Finance for a maturity comparison without assigning an analyst.
- “How to read a court decision without a dictionary.” → First committee amendment each year gets a free procedural review.
- “How to find a fault on a circuit board.” → Once a year inspect one public project's recorded bottleneck without commissioning a new report.
- “Another language. I wanted to know what the songs were about.” → Once per year request clarification of a foreign counteroffer before it expires.

These are distinct information actions. Ordinary meetings remain unrestricted. A free comparison replaces an analyst assignment costing 1 staff. An alternative briefing remains available to everyone. No action reveals an unknown fact.

**Q3 · “When the banks closed in 2009, what did you do that first morning?”**

- “I stood in line with an envelope of other people's pay slips.” → Petar remembers. Union trust +4. Preserve the envelope.
- “I helped the branch manager write down who was still owed money.” → Meridian contact +4 trust. A former depositor asks about the list.
- “I went on local radio and read out the addresses of the branches still open.” → Sia trust +4. Archive a recording.
- “I went home. I had someone to look after.” → Ren trust +4. Private memory. A later care-policy debate includes an optional personal account.

**Q4 · “Your first public posting as heir. What could go wrong if you went home early?”**

- “A whole district could miss payday.” → Treasury experience. Once per quarter +5 acceptance on a refinancing proposal. A creditor remembers an old assurance.
- “The night shift could walk out.” → Labor experience. Mediation costs 1 less staff, minimum 1. A former colleague expects priority.
- “A village would wait another winter for a permit.” → Local administration. First provincial permit review per quarter costs 1 less staff, minimum 1. A mayor expects access.
- “Two delegations could sign different versions of the same agreement.” → Treaty experience. +4 acceptance on one civilian agreement per quarter. An interpreter recalls an omitted clause.
- “The depot would send empty trucks to a flooded town.” → Supply experience. First funded maintenance action each quarter restores 3 extra availability. A supplier expects renewal.
- “Someone would face an eviction hearing alone.” → Legal practice. First bill review per quarter costs 1 less staff, minimum 1. A former client wants a hearing.
- “A name we promised to protect would go to print.” → Newsroom experience. Published independent audits remove 2 extra corruption. An editor wants a source protected.

**Q5 · Follow the answer, then ask about a mistake.** Use the corresponding object from Q4 in order — pay sheet, shift roster, permit, translation, dispatch note, court filing, proof copy.

> “I remember that [object] you kept in your desk. When you saw your signature on it and realized you'd got it wrong, who did you tell first?”

- “The person who was going to pay for it.” → Direct apology. Affected witness starts at +5 trust, supervisor recalls being bypassed.
- “The whole team. By then we needed everybody.” → Shared responsibility. A colleague can corroborate the record but expects credit.
- “My supervisor. I asked for a day to put it right.” → Private repair. Gain a confidential meeting, retain a dated obligation to correct the record.
- “I told myself it would go away. It didn't.” → Delayed admission. Unlock a candid response in the hearing and an unresolved apology. No automatic guilt over unrelated cases.

**Q6 · “Do you remember the night I told you I was leaving the royal foundation?”**

- “I asked what it would take for you to stay.” → Ren stayed for shorter shifts. An unanswered request for a weekend off returns.
- “I drove you to the station. We hardly spoke.” → Ren left the staff and came back tonight as a guest. Future contact is by letter.
- “I thought you were bluffing. I'm sorry.” → Ren left. Begin a repair thread and let Ren decide when to answer.

**Q7 · “When the foundation came under scrutiny, what did you say to the trustees?”**

- “We opened our books, even the embarrassing pages.” → Reformists +5 trust. Publish expenses by t2.
- “I agreed that the next list of trustees would come from the districts.” → Regional members +5. Hold local selection by t4.
- “I gave the old committee a seat at the table.” → Establishment +5. Consult them before replacing the trustees, or by t4.

**Q8 · “What did you promise when the microphones were off?”**

- “That the inland clinics would get power first.” → Reserve hospital power at least once by t2.
- “That the port workers would see a contract before we signed it.” → Consult Labor before the first port award. Review at t4 if no award.
- “That I'd tell people what the rescue package actually cost.” → Publish consolidated liability statement by t3.

Use existing promise rules. These sit beside the Green grid pledge. Include consultation, publication and local selection as explicit 1-staff orders. Review without an eligible award keeps a conditional promise open, with no penalty.

**Q9 · “What do you do when everybody in a room agrees with you?”**

- “Ask the quietest person what we've missed.” → Invite a junior analyst to the first debate.
- “Ask for five minutes alone with the figures.” → Begin with a private annotated brief.
- “Call someone who voted against us.” → Offer an opposition meeting before the first vote.
- “Sometimes I just want to get home before dinner.” → Delegate the first summary to the deputy and receive a personal note.

**Q10 · “It's nearly two. After you take the oath tomorrow, who should I call?”**

- “The people who cared for Mother. They should come in through the front door.” → A group photograph and an annual reunion invitation.
- “Nobody yet. Sit here a little longer.” → Quiet closing scene. Ren shares news of a move to Mera.
- “Someone back home. I want to hear an ordinary voice.” → A call to the Q1 contact. If Ren is that contact, replace with “Let's walk back through the old neighborhood.”

> The knife finally comes loose. Ren divides what is left of the cake and keeps the larger piece. “Your mother always said I did that,” Ren says. For a while the only sound is the refrigerator starting up.

### How a life continues

Store distinct experiences, specific memories, obligations, relationships and witnessed habits. Infer an evolving personality from the evidence below. At review build a short first-person biography from compatible clauses. Let the player edit any answer, see people and commitments already established, and optionally inspect gameplay consequences separately. Any answer may be skipped with “I'd rather keep that to myself.” Omit that memory, perk and liability. Use generic public records and an unassigned hometown where needed. Q5 uses “the document” if Q4 was skipped. A skipped Q6 leaves Ren a private guest. No penalties for silence. Skip-all yields a playable baseline.

Start capital 50, cabinet trust 60, administration 60. Build a fresh draft from immutable base data on edit. Apply confirmed answers exactly once. Use answer IDs and normalized event IDs to prevent double grants. Save the entire biography version. Direct quotes only reach witnesses. A reporter needs evidence to learn a private detail. The player can later contradict a habit. Use recent conduct and remembered exceptions to select dialogue without changing established facts.

|Window|Scene and conditions|Player agency and lasting effect|
|---|---|---|
|First morning|An object from home is unpacked. Ren's presence or letter reflects Q6.|Display it, put it away, or give it to someone. Persist its location. No points.|
|t2–4|First relevant proposal or t4 brings the Q4 contact. Q5 sets what evidence is available.|Disclose the relationship, recuse from the award or seek an independent hearing. Recusal delays one turn. A hearing can clear the matter.|
|t5–8|If Meridian needs support, use the Q3 witness. Otherwise mark the anniversary with a personal visit.|Permit testimony with consent, protect privacy or release verified aggregate records. Do not generate a banking crisis to use a line.|
|First parliamentary election|Return to Q7 and Q8, comparing the words with the actual vote and delivery.|Explain a compromise, acknowledge a failure or show the record. Never erase an old pledge.|
|Later terms|The home contact changes jobs, retires or moves according to their own recorded circumstances.|Ask for news, offer a private reply or leave the letter unanswered. Private correspondence takes no staff and grants no guaranteed access.|
|Last day|Return the remembered object or show an empty shelf. Quote a surviving witness only when eligible.|Close with one modest change in someone's life and one unresolved question.|

**Worked portrait.** “I grew up over a shop in Daran. When the banks shut, I was the one standing in line with the pay slips. Years later I learned to keep two copies of a shift roster. I still owe the second shift an apology.” Use the last sentence only for delayed admission. Two kings with identical work experience can arrive here with very different histories.

**A callback with no policy reward.** If the radio remains on the desk and the Venn feeder is operating, Leda sends a recording of the local evening show. “You can hear the hum stop halfway through. That's when they turned off the generator.” If commissioning is delayed, she instead asks where to mail a repaired tuning knob. If the radio was given away, address the current owner or omit the beat. If Leda has left, use only a previously recorded message with its date.

Choose three objectives from industrial diversification, constitutional order, affordable energy, fiscal independence, regional equality and peaceful borders. Record changes and reasons. These guide legacy writing without restricting policy.

### Personality inferred from conversation

Derive a personality type from the way the king answers. Never show a menu of personalities. A type is a revisable description of patterns. It confers no moral rank and never blocks a response. Use authored answer tags, entirely offline. Do not infer personality from family structure, age, name, hometown, education, occupation, how the king grieves, caring responsibilities or any skipped answer.

Initialize four of twelve axes. Positive poles are consultation C, candor D, attachment A and willingness to change R. Negative poles are independent judgment, discretion, boundaries and continuity. Both poles have useful responses and blind spots. Entries are evidence points in answer order, numbered from one. A dash means no evidence.

|Scene|First answer|Second|Third|Fourth|
|---|---|---|---|---|
|Q5 mistake|D+2 A+1|C+2 D+1|D−1 R+1|D+1| 
|Q6 leaving|C+1 A+1|A−1|D+1 R+1|—|
|Q7 trustees|D+2|C+1 R+2|R−2|—|
|Q8 promise|A+1|C+1|D+1|—|
|Q9 agreement|C+2|C−2|R+1 C+1|C−1|
|Q10 dawn|A+1|A+2|A+1|—|

Ask two short follow-ups before dawn. Use the prior reply in Ren's introduction.

- **Q11.** “Your mother insisted that every letter get an answer in her own handwriting. There are already two hundred upstairs. What do we do tomorrow?” “Bring me the first pile.” (R−2 C−1) / “Ask the clerks what actually reached people.” (C+1 R+1) / “Let the offices answer. I'll take the appeals.” (R+2 A−1).
- **Q12.** “If I disagree with you in front of the council, what would you like me to do?” “Tell me there and then.” (D+2 C+1) / “Wait until we're alone.” (D−2 A+1) / “Use the same channel as everybody else.” (A−2 D−1). If Ren left the staff, ask about a public family gathering instead. For a private guest use the same variant.

Sum each axis. Scores from −1 through +1 are unsettled. At absolute 2 or more select the pole. Label by the two strongest settled poles, ties C, D, A, R. Use descriptors consultative / independent, candid / discreet, warm / reserved, reforming / traditional. One settled pole yields a single descriptor. None yields “Still getting to know you.” Keep all twelve scores and evidence. The optional private journal can show the resulting type only after the conversation, accompanied by two specific memories. Never present it as a clinical judgment. Default public writing uses behavior, not labels.

Example Q5–12 answers 2, 1, 2, 2, 1, 2, 2, 1 yield C=9, D=3, A=3, R=3. The king appears consultative and candid by the tie rule. Ren says, “You still do that thing where you wait for the youngest person in the room to speak. Tomorrow they may need you to ask twice.” Show only if Q9.1 was chosen.

Primary pole grants one optional conversation approach per quarter. Consultation requests a second view, independence requests a sealed solo brief, candor invites a recorded objection, discretion offers a confidential hearing, warmth permits a personal introduction, reserve appoints a neutral intermediary, reform proposes a pilot, tradition requests a precedent. An unsettled king chooses one ordinary follow-up. These reveal context or a possible concession. None forces agreement. Secondary pole colors wording. A witnessed mismatch may invite an honest question, never an automatic penalty. The king can always act against expectation.

Every four turns recompute from half the opening evidence (round toward zero) plus the last eight distinct consequential acts, max ±1 per axis per act. Retain initial evidence for axes with no subsequent observations. Change a settled pole only after two consecutive reviews agree. Record the old interpretation and the event that shifted it. People update their own impression only from witnessed acts or verified reports. Persist raw answers, scores, evidence IDs, last review and pending changes. No rerolls from rereading dialogue.

## 04 · Scenario bible • The Narrows

Varenna (18.4 million people, capital Lyr, currency crown or V₵) lies on the northern Gulf of Aven. A 2009 banking collapse brought state control of the electricity grid. The 2015 Charter established parliamentary responsibility under Queen Mara. A 2022 refinery closure increased exposure to imports. In 2026 a court overturned a closed port concession. December’s election put Civic Renewal in office with the provincial Greens. The outgoing cabinet authorized a one-year supply contract that expires at the end of June. A disputed offshore survey and a September debt maturity complicate the renewal.

The king appoints the prime minister who proves majority support. The cabinet requires parliamentary confidence. Royal powers and countersignatures follow §28. Courts can suspend unlawful orders. The monetary council sets rates independently. Provincial assemblies issue construction permits. Civilian ministers authorize deployments under §15. The incumbent budget lasts through t=4. A minimum-service budget then covers payroll, essential services, interest and existing lawful contracts while votes continue.

|Assembly bloc|Seats|Leader|Primary demand|Red line|
|---|---:|---|---|---|
|Civic Renewal|86|Iven Tal|Modernize industry|Party split over secret concessions|
|Green Provinces|26|Nera Vos|Reliable rural grid|Unfunded closures|
|National Union|54|Daro Sen|Domestic control|Foreign control of port|
|Labor Front|32|Mira Tel|Wages and benefits|Uncompensated layoffs|
|Free Cities|12|Oven Lis|Open contracting|Secret awards|

112 government seats out of 210. Greens expect a funded inland grid project by close of t=3. A feasibility study alone does not fulfill it. A recorded renegotiation can extend it once to t=5. Majority 106. Charter amendment 140 plus referendum. The king has one suspensive return for bills with unresolved court objections.

### International system

|Actor|Tier|Opening trust / alignment / trade dependence / security dependence of Varenna|Domestic constraint and autonomous priority|
|---|---|---|---|
|Karsin, east|1|30 / 22 / 12 / 0|Fragile coalition wants offshore royalties. Seek joint survey if offered equal access.|
|Sela, west|1|65 / 72 / 28 / 40|Exporter with winter rationing. Prioritize domestic fuel stock.|
|Oris Union, across gulf|1|55 / 58 / 24 / 15|Parliament demands transparent port tenders. Offer development credit.|
|Tovan, north|2|48 / 50 / 14 / 5|Landlocked grain exporter. Seek rail transit.|
|Mera, island republic|2|60 / 48 / 10 / 0|Fishing communities oppose exclusion zones. Offer mediation.|
|Outer markets|3|50 / 50 / 12 / 0|Aggregate price and demand index. No bilateral treaty.|

Tier 1 opening annual GDP (million), inflation %, stability, cabinet support, fuel quarters, defense sustainment and next election turn are Karsin (97000, 8, 52, 48, 3, 64, 6), Sela (135000, 5, 68, 55, 4, 70, 8), Oris (410000, 3, 78, 61, 6, 82, 10). Opening real growth 2%, debt 55% of GDP and tension 3/10 except Karsin 6. Sela has a consultation pact with no automatic intervention. Oris has an open-tender convention. The Gulf Council can observe a ceasefire. The Aven Reserve Fund can offer conditional refinancing. No foreign actor knows the private ledger by default.

## 05 · Province map and development

The coordinate plan defines borders, ports and connectivity for the first drawable map. Use irregular hand-authored polygons with shared vertices, stable IDs and one label anchor per province. The schematic fixes adjacency even if shapes change. North is up.

```text
                         TOVAN
               01 —— 02 —— 03 —— 04
       SELA    |     |     |     |    KARSIN
               05 —— 06 —— 07 —— 08
               |     |     |     |
               09 —— 10 —— 11 —— 12
             West roadstead | East sound
                MERA     Gulf of Aven     ORIS
```

|ID / province|People k|Main activity and terrain|Grid / local trust / road capacity|Strategic site|
|---|---:|---|---|---|
|01 Aster|900|Grain plains|65 / 52 / 6|West crossing|
|02 Venn|1100|Hydro uplands|46 / 45 / 4|Dam|
|03 Keld|700|Mines, mountains|51 / 44 / 3|Rail pass|
|04 Rusk|800|Grazing plateau|54 / 42 / 4|East crossing|
|05 Lume|1300|Food processing|70 / 56 / 7|Fuel pipeline|
|06 Daran|2100|Machinery basin|62 / 49 / 8|Freight terminal|
|07 Senna|1600|Manufacturing valley|58 / 46 / 6|Grid junction|
|08 Tor|1000|Dry farmland|56 / 43 / 5|Border market|
|09 Isel|1500|Shipyards|78 / 55 / 8|West port, capacity 8|
|10 Lyr|3700|Services, capital|85 / 60 / 10|Assembly and central bank|
|11 Marel|2300|Trade delta|73 / 51 / 9|Container port, capacity 10|
|12 Cavo|1400|Fishing coast|59 / 47 / 5|Ferry port, capacity 4|

Road edges carry the lower endpoint capacity in abstract freight units per quarter. Rail adds 4 along 09–10–06–07–03. Signposted crossings to Sela at 01/05, Tovan at 02/03, Karsin at 04/08. Inland means 01–08. Port 09 connects to West Roadstead. Ports 11 and 12 connect to East Sound. Lyr reaches the sea through its adjacent ports. Both sea zones connect to the gulf. West serves Mera, east faces the survey zone, gulf serves Oris. Track external hubs with equivalent abstract links. Foreign interiors use theater summaries.

Allocate supplies by minimum travel cost on open edges, subtract residual capacity after each shipment, break ties by edge ID. Protect civilian essentials first, then contracted traffic, then other requests by explicit priority. Affected regions show shortages, alternative routes and lost output. Map layers show owner versus controller, power, jobs, trust, projects, logistics, readiness and confidence-dated intelligence. Selecting an area opens a matching keyboard-accessible table row. All map interactions use the same orders as the desk.

## 06 · Cast, institutions and memory

|Minister|Competence / trust|Voice, blind spot and opening counsel|
|---|---|---|
|Elena Marović, Finance|88 / 62|Counts obligations precisely, discounts hardship. “September’s creditors won’t take a promise of cheaper power.”|
|Borel Kest, Energy|74 / 58|Former engineer, underrates financing risk. “At Venn the spare transformer is already carrying load.”|
|Rima Sol, Labor|79 / 66|Union mediator, favors formal workers. “A rebate on a bill won’t reach tenants on shared meters.”|
|Tarin Vale, Foreign Affairs|82 / 60|Patient negotiator, overestimates treaties. “Mera will host us if its fishers have a seat.”|
|Adel Renn, Defense|76 / 57|Quartermaster, discounts public optics. “Pay the workshops before ordering another fleet.”|
|Ina Ser, Justice|85 / 61|Former judge, underestimates delay. “Publish the terms before asking the chamber to bind the next government.”|

Recurring actors include Judge Lio Ren (due process), union chair Petar Din (wages), grid contractor Uma Rell (solvency), commander Eda Kor (professional autonomy), reporter Sia Venn (sources), central banker Reva Dol (price stability), Sela negotiator Jor Elt (winter supply), Karsin premier Ina Tarr (reelection). Ordinary lives follow nurse Leda in Venn, machinist Sami in Daran and ferry electrician Olin in Cavo. Store occupation, province, observed conditions, prior scene and unresolved commitment. Revisit a person when conditions change.

Every actor has biography, age, position, preferences, competence, leverage, red lines, relationships and authored speech variants. Trust defaults 50 except listed values. Initial union 47, business 52, civil liberties 55, elites 50, court credibility 68, defense confidence 60. Apply changes once per cause. A kept promise adds 8 trust and a broken one costs 12. Unresolved grievances persist. Completed memory salience halves every eight turns, while records remain searchable. A retired or deceased actor cannot appear in a live role. Successors inherit office obligations and institutional memory, never personal favors.

Ministers are loyal but fallible. Advice ranks feasible options by portfolio benefit, risks and remembered commitments. Competence affects forecast range (±ceil((100−competence)/10) index points), never ledger truth. Replacement takes one quarter under a deputy at −10 competence and costs 4 capital. Routine questions are free. Major meetings reserve royal agenda time under §28. A promise, dismissal or concession enters the order review.

### Relationships between people

For each ordered pair store trust T, affection A, professional respect R, grievance G and willingness to confide W on 0–100 scales. Also store promises, debts of gratitude, personal boundaries, current contact, family links, office and witnesses. Defaults for known colleagues are (50,35,50,0,40). Ren toward the king begins (72,80,55,8,75), Elin (64,74,50,12,60), Tal (57,36,62,8,44). Reverse edges initialize separately. The player chooses his own feelings. Outgoing player records store actions, never an invented inner monologue. A party, a minister and the ministry all have separate identities. §6 minister trust initializes T toward the king. Institutional indicators remain separate.

|Verified experience|ΔT|ΔA|ΔR|ΔG|ΔW|
|---|---:|---:|---:|---:|---:|
|Specific promise kept|8|1|3|−4|2|
|Promise broken without warning|−12|−3|−4|10|−6|
|Respect a private refusal|1|3|1|−2|4|
|Expose a confidence without permission|−15|−6|−2|12|−20|
|Publicly disagree and defend the other's right to speak|0|0|4|−1|2|
|Acknowledge harm and carry out agreed repair|5|2|3|−8|3|

Use these entries once per obligation, replacing any duplicate generic trust grant. For a direct participant use full weight. For an observer use confidence × relevance (1 for personal stakes, .5 same institution, .25 otherwise), round once per aggregate. Private affection never propagates to witnesses. An unverified allegation can alter a provisional impression only. On correction remove that provisional contribution, preserve what was said and schedule a possible apology. Store actor, source, evidence, subject, action, consent and date. Keep the strongest evidence per incident. Apply only the incremental difference on corroboration. Clamp after monthly aggregation.

Unresolved serious grievances never decay by themselves. Other grievance fades by 1 per quiet quarter. A completed repair cannot erase the underlying memory. Apologies open repair requests. Repeated apologies give no points. Relationships may cool after years apart, but never manufacture betrayals. A minister can admire the king while opposing his bill. A sibling can love him and campaign for limiting his powers.

**Audience example.** Ren's private confidence is exposed. The vector becomes (57,74,53,20,55). An agreed correction later makes it (62,76,56,12,58). A threshold of W≥60 for another sensitive disclosure still fails. Ren can instead talk about the ferry or end the meeting. Consent, availability and role boundaries always take precedence over numerical eligibility. Present dates, remembered words and behavior to the player. Keep raw vectors in development tools.

### Family and ordinary life

Adrian, the surviving royal consort, wants his private letters returned. Uncle Tomas defends customary royal powers. Aunt Amalia runs the foundation and wants an independent audit. Elin wants to choose her public duties. Ren wants time to build a life outside court. None has a permanent role as ally or antagonist. If another eligible relative exists, record lawful renunciation or grounds of exclusion before ranking Ren. Adrian married into the house. Tomas and Amalia signed registered renunciations before the Charter, with their descendants' eligibility preserved under the collateral succession rule.

Quarterly personal queue draws from invitations, family dinners, weddings, hobbies, birthdays, retirements and quiet correspondence. No obligatory emotional penalty for postponement. Allow a silent vignette with no state change except scene continuity.

> A child has fallen asleep on the sofa beside a book with a finger still marking the page. Your secretary arrives carrying a red folder. “Can I put this on the table?” Read it there, ask for a lamp in the next room or leave a bookmark. Use only if a child is present and the folder can wait. No reward.

Age advances on birthdays. Offer a first placement from 16 with consent, higher education, a provincial service year, a foreign exchange or a private career. Each yearly placement develops a corresponding skill by 4, capped at 80 through training alone. An heir may refuse, choose another field or seek lawful renunciation. Never assign parental personality to the child. Early adulthood emphasizes independence, midlife introduces competing responsibilities, later life includes retirement and mentorship. Carry personal possessions and invitations only to their rightful owners.

**Eight households.** Follow Leda's clinic household in Venn, Sami's machine shop family in Daran, Nila's shipyard household in Isel, two young renters in Lyr, an Aster farm, Olin's ferry household in Cavo, a Rusk border family and a Marel grocer. Link each to a cohort, employer, tenure, rent or debt contract, earnings, service access and school record. They are sampled members of the population and add no duplicate consumption or jobs. Select scenes on verified changes. A pupil met in 2028 may write in 2043 only if school access, graduation, relevant training, an actual vacancy and employment all occurred. Otherwise write a different truthful outcome or leave the thread quiet. Give each household a goal independent of the king.

## 07 · Starting ledger and notation

Money in millions of crowns unless marked FX (millions of gulf units). Store money in integer thousands, ratios in basis points, rounded half away from zero at posting. Use unrounded intermediates where possible. Index values range 0–100. Clip after aggregated changes. Percentages in equations use points unless divided by 100. Changes are quarterly unless marked annual. These are game rules for a fictional economy.

|Opening stocks|Value|
|---|---|
|Cash / protected minimum / reserved current projects|2800 / 1500 / 0|
|Debt / unused emergency credit|60680 / 1200|
|Domestic notes|600 due t3, 40080 long, both at 6% annual|
|Foreign bonds|20000 FX at 4%, initial exchange 1 crown/FX|
|Long maturities|Domestic 1002 each quarter t9–48. Foreign 500 FX each t13–52. Store individual lots.|
|FX reserves / quarterly imports / exports|7200 / 5400 / 5000|
|Nominal and constant-price annual GDP / previous real growth|82000 each / 1.6%|
|CPI / annual inflation / annual policy rate / sovereign spread|100 / 12.6% / 8% / 320 bp|
|Workforce / employed, thousands|9000 / 7722|
|Approval / legitimacy / stability / coalition cohesion|56 / 62 / 62 / 64|
|Press freedom / judicial independence / corruption / institutional control|72 / 75 / 36 / 42|
|Political capital / administration / confidence of households|50 / 60 / 48|
|Security loyalty / professionalism / autonomy / civil oversight|64 / 68 / 48 / 62|
|Health / schooling / research / infrastructure / energy independence|64 / 68 / 42 / 58 / 40|
|Food and housing affordability / inequality index / real wage|55 / 46 / 44 / 100|

Starting quarterly revenue 5000 = income 1600 + consumption 1500 + business 900 + customs 500 + public dividends 500. Baseline operating expenditure 4600 = payroll 1500 + benefits 950 + health/education 800 + defense 600 + energy support 450 + other 300. Interest 810.2 = 40680 × .06/4 + 20000 × .04/4. Fiscal deficit 410.2. Free room 889.8 before orders. Debt/GDP 74%. Import cover 4 months. Initial unemployment 14.2%. Initialize four historical real GDP quarters to 20500 each, CPI history backcast at constant compound 12.6% annual. Store opening year-on-year growth as a separate historical observation.

## 08 · Resolution contract

1. Snapshot opening state, prior reports and content version. Verify turn ID, order versions, targets and mutually exclusive groups. Reject stale plans with specific reasons. Candidate validation has no side effects.
2. Forecast mandatory flows including maturities and existing commitments. Reserve cash and staff for all selected orders together. Capacity = floor(administration/10), initially 6, replenished quarterly. Political capital is a stock. Reject oversubscription. Require explicit financing for any planned breach of the protected floor. No fixed count limit.
3. Lock the order list. Resolve accepted financing, conditional diplomatic agreements, negotiations, legislative votes, legal review and authorized decrees in that order. Same-turn enabling requires a declared dependency. A failed prerequisite releases reservations and blocks dependents. No undeclared use of contingent receipts.
4. Post authorized cash flows. Settle maturing obligations, old coupon interest and current operating costs. Execute production, trade, prices, monetary response, social change, logistics and conflict. Foreign and domestic actors choose from the same opening snapshot, resolve competing claims by treaty priority and stable ID.
5. Advance projects, procurement, court cases, scheduled effects and promises. Apply current deliveries to next quarter’s productive capacity. Resolve elections, confidence, emergency expiration and institutional changes. Test endings after simultaneous outcomes settle.
6. Reconcile all accounts. Persist receipts, private facts, public observations, a historical entry and RNG state in one commit. Present results, advance to the next opening if play continues. On failure restore the entire prior snapshot, display diagnostics and allow retry.

Order results are successful, partial, delayed, blocked, failed or pending. Record reason, charged resources, released amounts, next review and linked events. Failed negotiations spend the staff time used. No refund of completed work. Use explicit t+N dates. A new timer cannot fire twice on creation. No preview, reload, map click or report consumes a random draw.

## 09 · Treasury, credit and foreign exchange

Cash close = cash open + cash receipts − cash expenses + loan proceeds − principal repaid. Fiscal balance = recognized revenue − recognized expenses including interest. Debt close = opening principal + issued − redeemed + recognized FX revaluation + capitalized arrears. Never count principal as income or interest twice. Ring-fence current dues once. Future commitments appear on a rolling eight-quarter schedule with a warning beyond it.

Opening spending room = max(0, cash + certain receipts + committed financing − mandatory cash out − current reserves − floor). Count only incremental orders against room. Show conditional bids separately. Mandatory shortfall uses authorized credit at policy rate + 5 points, then records unpaid claims by creditor, actual paid amount and due date. First miss opens a restructuring hearing. A payment plan changes stated dates only with creditor consent. New debt accrues interest starting next quarter. New domestic issues price at policy rate + spread/100 percent, with explicit term. Quarterly spread in bp = clamp(100,2000,320 + 6(debt ratio−74) + 12(62−stability) + 250 if in arrears). Rating bands A below 200, BBB below 400, BB below 700, B otherwise, D for unresolved default. Here and below clamp is written (minimum, maximum, value).

Next revenue lines multiply their opening bases by current relative nominal labor income, household spending, operating surplus, nominal imports and state energy output respectively, then by legislated tax multipliers. Use indexes relative to the **scenario** baseline to prevent double compounding. Benefits rise by 25 per unemployment point above 14.2. Index payroll and services annually to half prior inflation, subject to enacted budget. A policy changing a line records start, expiry, funding source and beneficiary.

Current account = FX exports − FX imports + net income and transfers (initially −200 foreign coupon). External balance = current account + net external financing + private flows (initial 400). With reserves available the central bank absorbs half a deficit up to available reserves or saves half a surplus. Remaining adverse gap raises crowns/FX next turn by up to 8%, at 1% per 100 gap, offset by 0.25 percentage points per rate point above 8. Reverse for surplus. Foreign coupon is a treasury expense and a balance-of-payments outflow, posted once per ledger. Revalue outstanding foreign principal at closing FX. FX reserves belong to the central bank.

## 10 · Output, trade and living standards

|Sector|Annual real value added|Jobs k|Import share %|Power dependence %|Export share % of total exports|
|---|---:|---:|---:|---:|---:|
|Agriculture|8200|1120|15|20|12|
|Manufacturing|16400|1420|45|75|34|
|Construction|6560|620|25|45|2|
|Market services|20500|2010|12|30|12|
|Energy|6560|290|60|90|6|
|Mining|4100|270|20|70|12|
|Transport|8200|740|40|65|12|
|Public services|8200|950|10|35|0|
|Technology|3280|302|30|55|10|

Initialize sector potential to annual value added / 4. Allocate 60% to provinces with matching industries by population and 40% nationally by population. If no match allocate all by population. Normalize rounding by largest remainder. Aggregate value added once, exclude intermediate sales.

- Each sector has demand, potential, unit labor productivity, input coverage and electricity served. Initial demand equals potential. Coverage starts at 1. Reliability scores indicate risk, not automatic rationing. Compute deliverable potential = potential × (1−import share × missing input fraction) × (1−power dependence × outage fraction), shares as fractions. Actual = min(deliverable, demand). Distribute scarce energy to essential services first. An outage enters the formula only once.
- Next potential grows 0.4% per quarter plus completed capacity and productivity gains less recorded damage. Demand growth in percent = clamp(−8,8,0.4 + .04(household confidence−48) − .12(rate−8) + export fraction × foreign demand growth + sector order shock). Domestic project purchases increase demand by domestic share of work delivered, then expire. Productivity grows 0.2% quarterly plus skills effects. Jobs move 35% toward output/productivity each turn within workforce limits. Unemployment = 100 × (1−jobs/workforce).
- Quarterly exports by sector = base FX exports × relative actual output × foreign demand index × route fulfillment. Imports = 5400 × weighted relative input demand × foreign price index × delivery fraction. Initialize all multipliers to 1. Calculate import coverage from physical deliveries before computing production. Track energy in 100 baseline units, 40 domestic and 60 imported. Stock starts at 15. Each lost contract unit can be replaced by stock or a signed alternative. Reserve purchases cost the quoted price and use capacity. Avoid simultaneous spending of one unit.
- Calculate CPI, real output, nominal output and the GDP deflator using §29. In the compact fixture carry base output prices forward until explicitly changed. Compare annual inflation with four quarters earlier, sum the last four quarters for annual GDP and compare like quarters for year-on-year growth.
- Monetary council moves the rate up to 1 point toward max(0,4 + .5(annual inflation−4) − .25(unemployment−10)) each close. Wage bargains raise nominal wages by 60% of prior quarterly CPI change plus negotiated gains. Real wages divide by relative CPI. Food and rent use their own observed prices. Affordability = opening score × relative disposable income / relative basket price. Household debt service reduces disposable income. Default debt service 8% of pay, +0.3 points per rate point above 8.
- Track income groups low/middle/high at 40/45/15% per province, opening income factors .55/1/2.2. Apply payroll, job losses, tariffs and transfers to eligible groups. Increase inequality index by half the quarterly percentage growth gap between high and low disposable income. Regional grievance rises 3 for outages over 10%, 2 for worsening unemployment, 4 for a broken local promise, falls 2 on an ordinary adequately supplied quarter. Start at 100−local trust. At 65 open a petition, at 75 with union trust below 40 allow a strike ballot. Two consecutive quarters below 55 close the dispute.
- Local approval target = clamp(0,100,56 + .6(real wage index−100) − 1.5(local unemployment−14.2) − .4(grievance−initial grievance) + policy memories). Move 25% toward target each quarter. Aggregate by population. Household confidence moves 20% toward mean of approval and food affordability. Stability moves 15% toward mean of approval, legitimacy and 100−national grievance. Retain fractional changes.

Annual development review moves education, health, infrastructure, research and administrative quality by up to 2 points toward funded service quality (initial score × actual per-capita provision / required provision plus project bonuses). Every five education or research points above baseline adds .05 percentage points quarterly productivity growth. Annual population growth starts .7%, workforce follows with a four-quarter lag. Internal migration shifts up to .5% from high-grievance to low-grievance areas annually, conserving people. Update housing pressure accordingly. Record emissions as fossil units used per unit of output. No instant transformation.

## 11 · Parliament, law and public power

Bloc support starts at 90% for Civic, 75% Greens, 20% National, 30% Labor, 35% Cities. Add 20 points for a matching demand, 10 for a negotiated written concession, .5 per leader trust point above 50 (symmetric below), and .3 per cohesion point above 64 for government blocs. Opposition can support aligned bills. A red line sets zero until amended. Whips report an estimate before voting. At resolution round seats × clipped support fraction per bloc to nearest seat. Record the roll call. Confidence votes use 100% government and 0% opposition defaults, modified by defection agreements, withdrawals and signed support.

Table bill → committee next quarter → accept amendment, negotiate delay or vote → court review where required → promulgate. Budget, confidence and emergency ratification may go directly to a vote. Bills expire at dissolution. Decrees require a statutory power, appropriations and a sunset. A challenge suspends acts outside delegated scope. Court uses authority, procedure, rights and evidence tags. Cure a defect by amendment or repeal. A returned bill can pass again after cure. Two rejected budgets trigger confidence. Losing confidence opens one quarter for a replacement majority, then an election if no rival is appointed.

Green trust begins at 60. Missed grid pledge costs 20 trust and 15 cohesion. At trust below 45 Greens demand a written cure by next close or leave. Fulfillment adds 8 trust and 5 cohesion. Capital regenerates 2 plus 2 if approval ≥55 each quarter, loses 5 on a failed floor vote. Spend 5 to secure a whip meeting (+5 support points for one receptive bloc once per bill). Legitimacy rises 2 for respected adverse rulings and falls 6 for unlawful action. Distinguish institutional control from legitimacy. Oversight, press freedom and judicial independence change through named statutes and court outcomes.

Election model uses last seat shares as initial polling weights. Per province multiply governing weights by clamp(.4,1.6,1+(approval−50)/60), opposition by the inverse factor. Add 10% relative weight for a delivered local priority, subtract 15% for a broken pledge. Normalize, aggregate by eligible population, apply a 4% national threshold and largest remainder across 210 seats, ties by ID. Reset polling from actual vote shares with a 1% floor for small parties. Allow one round of coalition talks. The largest party has no automatic right to govern.

## 12 · Diplomacy and autonomous actors

Every agreement holds parties, start, duration, quantities, payment schedule, dispute venue, exit notice and breach remedy. Consultation, transit, guarantee and mutual defense are distinct clauses. Track trust, alignment, economic and security dependence, bargaining leverage, outstanding favors and leader relations separately.

Acceptance = 0.4 trust + 0.2 alignment + 0.2 partner benefit + 0.2 domestic support + concessions + experience − burdens. Use 0–100 ratings with stated terms. At 60 accept, 45–59 counter, below 45 decline. Red lines override. Counters persist one quarter. Keep promises for +5 trust, breach for −12 and contractual penalties. A mediator can add 8 once per dispute. Never disclose exact hidden scores.

Each turn tier 1 actors compare affordable actions by 3 × domestic urgency + 2 × strategic gain + reliability − cost − risk, each input 0–10. Include wait at 12, break ties by stable ID. Use published scenario conditions to assign high 8, ordinary 5 or low 2. Sela restricts exports below two quarters of fuel, Karsin prioritizes a domestic deal below 45 support, Oris pauses opaque projects. Tier 1 applies §10 aggregate growth, fiscal balance, trade, elections and readiness with scenario baselines. Tier 2 reviews stability and contracts every second quarter. Tier 3 revises prices annually. Promote an actor upon war or a major treaty, retaining existing facts. Factions use the same choice procedure for petition, bargain, support, withdraw or wait. Persist a private reason and an observable consequence.

## 13 · Projects and procurement

A project stores sponsor, province, operator, authorized ceiling, forecast cost, paid, outstanding, staff, dependencies, planned installments, work units, permits, maintenance and commissioning tests. States are proposed, authorized, contracted, building, testing, operating, paused and canceled. No progress before permit and mobilization. Work delivered = planned work × min(1, staff coverage, material coverage, route coverage). Pay verified work plus agreed mobilization. Reforecast unfinished work. Overruns require a new vote above the ceiling. Canceling pays booked work and the contract termination fee. Never restore sunk cost.

Venn grid contract with Rell Works costs 600. Pay 150 on signing for equipment, then 150 in each of the next three quarters for three work units. One qualified crew and two freight units required per work quarter. Test on final delivery. Next opening adds 15 Venn reliability and 8 domestic energy units, maintenance 12/quarter. A missed delivery postpones that installment. Termination costs 10% of unperformed work. A procurement audit can reveal a disputed invoice, with a hearing before any finding.

Defense orders pass approval, contracting, manufacture, delivered inventory, crew training and certification. Example transport order costs 240 across three 80 installments, then one training quarter, +10 logistics only after certification, upkeep 8 quarterly. Unfunded upkeep reduces equipment availability by 3 per quarter. Inventory and trained capacity are separate ledgers.

## 14 · Intelligence and information

Maintain private fact → dated source report → ministry assessment → optional public release. Reliability begins at .65. On verification update to .8 × old + .2 × accuracy (0 or 1). Independent corroboration adds .15 per distinct source family, staleness subtracts .1 per quarter. Confirmed requires direct verification. Otherwise high ≥.8, moderate ≥.55, low below. Conflicting credible accounts are disputed. No report means unknown. Cabinet forecasts and map overlays consume the same filtered observations. Rumors remain attributed and labeled. Published corrections persist. No hidden schedules in player history, tooltips or accessibility text.

## 15 · Strategic war and civil control

Defense opening index vector is personnel coverage 80, training 63, equipment 65, maintenance 58, transport 62, readiness 61, command cohesion 70, air cover 48, information 50, industrial support 40, interoperability 55. Stocks cover three quarters of normal demand. Store theater assignments so the same resources cannot serve twice. Parliament approves war and treaties. A declared defensive emergency permits a one-quarter response pending ratification. Each quarter offer restraint, talks, relief, mobilization, defense or settlement subject to law. Show civilian displacement, lost trade and fiscal burden.

Track peace → dispute → crisis → armed conflict → ceasefire → settlement. At tension 8 with an unresolved claim open crisis talks. War requires an explicit hostile decision with authority or a documented foreign ultimatum, refusal and independent foreign commitment. High tension alone cannot start war. Mediation lowers tension 1 on accepted talks. Successful joint survey lowers it 2. Respect a ceasefire for two quarters to open a final settlement.

For each contested theater allocate personnel and freight. Supply ratio = min(1, allocated deliveries plus released stocks divided by demand), consuming used stock. Sustainable strength = assigned formation equivalents × min(personnel, equipment, training)/100 × supply ratio × (.5 + command cohesion/200). Readiness below 50 caps assignment at half. Include air cover and information as separate loss and confidence modifiers. Compare opposing strengths. A ratio above 1.3 for two consecutive quarters changes control of one contested province. Reverse below 1/1.3. Equal or both zero holds. Never change ownership before settlement. Uncontested recovery requires a withdrawal agreement. Each contested quarter costs 100 per formation, lowers availability by 4 and raises local grievance 6. Displacement transfers 2% of affected population to connected safe provinces, or records those stranded. Rehabilitation and family return remain after peace.

Opening Varenna has 4 equivalents, Karsin 5 at 70 personnel, 65 equipment, 60 training and 64 cohesion. Normal supply demand 1 per equivalent, contested 2. Defense confidence drops 5 during unpaid service. Loyalty falls 6 for unpaid service, 5 for an unlawful command or lost capital, recovers 3 with oversight and funded service. Unreviewed emergency extensions grant autonomy +8 and cost oversight 8. Civilian reform restores oversight 6 and lowers autonomy 4 after a vote. Coup and defeat tests use §22.

## 16 · Orders and conditional events

Use immutable definition IDs and separate instance IDs. Prefixes are D executive, L legislative, P diplomatic, E financial, S defense, I infrastructure, N intelligence, R appointments, M public communication, O factions, G social and H exceptional negotiations. A code persists for the life of an offer. Customization uses authored amounts, targets, clauses and counteroffers. Free typing is limited to names, notes and search. The offline game never interprets arbitrary directives.

Every card displays title, text, upfront and future cost, staff, duration, sponsor, required consent, benefits, material risks, incompatible orders and status. Show known costs exactly. Unknown outcomes use qualitative assessments. Apply discounts consistently in preview and settlement. Only explicit amendments may change an accepted offer.

Event fields include eligibility expression, priority, actors, earliest turn, deadline, cooldown, occurrence cap, competing group, known information, default consequence, options, effects and follow-ups. Evaluate against a frozen snapshot. Surface all legal deadlines and at most two optional major scenes per quarter. Defer optional ties by urgency, age then ID. Recheck eligibility on presentation. No random disaster quota. For chance-based voluntary opportunities use one seeded draw per eligible occurrence, record it privately and never reroll on reload. Default optional opportunity chance .25 with four-turn cooldown. Mandatory events use explicit conditions.

## 17 · Narration and the desk

A briefing selects the most consequential verified change, attaches a human scene, then lists orders and external developments. Each paragraph references entity IDs and a before/after measurement. Avoid repeating an opener within four turns. Give each advisor one short statement and a disagreement or uncertainty when material. The three rumor slots can report no new corroborated developments. Do not invent a quote to fill a slot.

Authored dialogue node = speaker, condition, line key, available responses, information learned, pending order, next node, exit. A meeting may inform a later choice. Repeating it cannot yield further benefits. Private choices with binding effects enter the review sheet. Every quarter includes a routine government option. A successful campaign can focus on repayment, service quality, negotiations, succession and development.

## 18 · Playable opening • The second transformer

> At 06:10 the lights go out in the west wing of Venn’s hospital. Leda rolls the vaccine refrigerator across the corridor and plugs it into a red socket. In Lyr, the first paper on your desk is a letter from the Greens asking for a start date.

**Executive briefing.** The outgoing energy contract covers 60 imported units through June. Sela wants a two-year commitment. Capacity in Venn is unreliable, though national stocks still cover short interruptions. The assembly votes on its committee chairs in March. The treasury owes 600 principal in September. No hostile deployment has been confirmed.

**Street, unverified.** Tenants say the new bill credits will go to landlords. **Elite, unverified.** Two Civic members are asking who owns Rell Works. **Foreign assessment, moderate.** Mera’s envoy believes Karsin will accept shared survey data. Use opening minister lines in §6.

Opening desk shows cash 2800, spending room 889.8, staff 6, capital 50, next maturity t3. The following entries are the canonical starting menu. Costs are immediate unless stated. “Now” means at resolution. Offer a separate order to decline or let a clock run.

|Code and action|Cost / staff|Timing and authority|Rule and trade-off|
|---|---|---|---|
|I01 Sign Venn grid contract|150 / 3|Now under existing appropriation and permit|§13. Meets pledge, ties up three payments.|
|G01 Credit shared meters|120 / 1|Now for this quarter by emergency benefit authority|+4 low-income food affordability for one turn, +3 union trust. Expires unless renewed.|
|E01 Issue domestic notes|0 / 1|Now, authorized ceiling 600|Receive 600 principal due t+12. New interest from t+1. Once per authorization.|
|E02 Freeze vacant posts|0 / 1|Next two quarters by decree|Reduce payroll 60 each, administration −5 during freeze. No stacking.|
|P01 Renew Sela supply|40 / 2|Offer now through t2|Benefit 75, support 60, burden 0. On acceptance secure 60 units t3–10 for 90 extra per quarter. Fee on acceptance only.|
|P02 Diversify via Oris|30 / 2|Offer now through t2|Benefit 85, support 70, open tender adds 5. Secure 40 units t3–6 for 70 extra per quarter if accepted. Mutually exclusive with P01.|
|H01 Invite Mera to mediate|15 / 1|Now, foreign ministry|Mera accepts if fishing access included. Opens survey talks, domestic critics cost 2 capital.|
|O01 Extend the grid pledge|0 / 1|Now if unsigned, costs 5 capital|Greens accept once at trust ≥50, new deadline t5. Conflicts with I01.|
|L01 Open contracting bill|0 / 2|Committee t2, vote t3|Cities and Greens aligned. On passage −4 corruption, +5 Oris trust, +1 staff for next procurement review.|
|S01 Fund maintenance backlog|80 / 1|Now under defense appropriation|+6 equipment, +5 maintenance. Delays any competing overhaul in the same workshop.|
|N01 Verify survey reports|20 / 1|One quarter, civilian oversight|Add an independent source if Mera participates. Otherwise report remains incomplete.|
|M01 Publish grid invoices|0 / 1|Now if I01 signed or bundled|+3 legitimacy, −4 contractor trust. Open hearing if a discrepancy exists.|
|R01 Install acting grid director|0 / 1|Now, costs 4 capital|Acting director secures one crew next quarter. −4 Energy minister trust.|
|D01 Reserve hospital power|35 / 1|One quarter, existing emergency mandate|Protect hospital service, move up to 2 scarce units from industrial use. No extra supply.|

### Reference resolution

Choose I01, G01 and P01. Staff 3+1+2=6. Sela acceptance = 26+14.4+15+12=67.4 before biography. Immediate expense 310. Receipts 5000, expenses 5720.2, net financing 0, fiscal balance −720.2, closing cash 2079.8 and room above the floor 579.8. Principal before revaluation 60680. Reserve the next grid installments in the forecast. Sela premium begins t3. An otherwise identical quarter with E01 replacing G01 closes at 2799.8 cash and 61280 principal before revaluation. No extra revenue. The order desk must reject adding H01 to the first bundle because it requires a seventh staff unit.

> Leda opens a crate marked VENN and finds three steel brackets. The transformer is still at the port. “Should I tell the night shift we can move the fridge back?” she asks.

Offer a verified delivery schedule or a site visit. Neither changes physical progress. Once commissioning occurs return to Leda and report whether the ward actually received power.

## 19 · Campaign development and recurring policy library

|Window or trigger|Choice and downstream state|Recovery or continuation|
|---|---|---|
|t2 supplier deadline|Renew, diversify, buy spot or accept rationing. Spot costs 3 per missing unit up to 30 per quarter.|Stock covers remaining shortage until depleted. Offer short tenders every quarter, then a new contract review two quarters before expiry.|
|t3 maturity|Repay, issue notes, draw approved credit or seek restructuring.|Fund offers four-quarter extension for 30 fee and public audit. Refusal preserves discretion and payment due.|
|t3 or t5 coalition review|Verify signed project. Apply §11 and call a meeting if breached.|Fund the project, bargain with Labor for benefits, seek minority support or face confidence.|
|t4 budget and each year thereafter|Approve indexed budget, shift up to 100 between lines or request temporary supply.|Health cuts affect service review. Rejection opens committee bargaining.|
|t5 survey season, then annually|Share data and split fees equally, defer, or contest the license.|Equal terms with Mera lower tension. Unilateral exclusion raises it 2. Karsin may offer an ultimatum at crisis level.|
|Two low-output quarters in Daran|Union requests wage insurance. Approve 100 for two quarters or fund retraining for 160.|Insurance cushions 4 grievance now, retraining adds 2 skill points after four turns. Closure still possible.|
|t6 Karsin election|If support below 45 replace premier with a coalition seeking fees. Otherwise reaffirm existing cabinet.|Treaties survive elections. Open a ratification scene on outstanding offers.|
|t8 court vacancy, every 12 thereafter|Nominate independent judge (+5 independence) or party jurist (−6 independence, +4 control).|Requires 106 votes. Vacancy keeps prior rules in force.|
|t12 and four turns before each election|Publish government record. Select up to three measurable pledges.|Each fulfilled pledge adds local weight. Missed promises remain in the archive.|
|t16 or early dissolution|Run election, negotiate support, test investiture.|Confirm the new ministry. Reset the election clock only. Carry debt, actors, consequences and projects forward.|

Repeatable actions supplement the opening menu. Each requires a valid target. Default 1 staff and no cash unless listed. Match timing to the ordinary legislative or executive process. Every benefit has a cost, expiry or opportunity cost.

- Fiscal committee can propose ±1 point on the baseline 15% consumption tax. Scale receipts by new/15. Each increase reduces low-income purchasing power 2 points until reversed. Restrict rate to 5–25%. An enacted refinancing authorization restores E01 up to the approved ceiling. Retire outstanding callable debt at par with available cash.
- Approve a province clinic (3 × 60, 2 staff on signing, +5 service score on delivery, 6 upkeep) or technical college (4 × 75, 2 staff, +4 skills, 8 upkeep). Prioritize one site per available crew. Begin with two national crews and one grid crew. Expand training for 100 and two turns per crew.
- Negotiate a transit treaty with Tovan (benefit 75, support 65, guaranteed rail slots +10 acceptance, +2% agricultural demand while active, consumes 2 rail units for eight quarters). Review, renew, suspend for breach or withdraw with one quarter notice.
- Call wage talks, request an audit (20, 2 staff, one quarter, −3 verified corruption with publication), negotiate party support, hold an inquiry, consult a lawful successor, initiate abdication, or request a recorded confidence vote. Party support requires a policy pledge matching its demand. A breached pledge removes its seats from the agreement.
- Defense menu includes maintenance, transport order, demobilization, monitored ceasefire and parliamentary oversight. A jointly accepted ceasefire freezes changes of control. Demobilization saves 50 per released formation and requires two quarters to restore it.
- Emergency declaration requires war, disaster or a verified critical shortage. Ratify within one turn by 106 votes. Each renewal requires a new vote, public review and continuing cause. A bypass attempt triggers court review, −8 legitimacy and the §15 autonomy effect. No emergency automatically grants permanent authority.

### Standing routes to recovery and optional achievements

- After Venn is contracted, unlock one grid upgrade per province below 90 reliability. A new feeder costs 3 × 90, 2 staff on approval and 5 upkeep. Add 12 reliability on commissioning. Offer maintenance grants of 25 to restore 3 points of deterioration per turn up to the highest commissioned level. One active feeder per province.
- A press independence statute requires 106 votes, open appointment hearings and 20 annual funding. Add 8 press freedom on passage. Suspend the gain if funding lapses. An independent charter pact can include this bill. A verified press restriction costs 6 freedom and opens judicial review.
- Launch job placements at 80 per quarter per 40 thousand trainees, maximum two cohorts per quarter. After two quarters fill actual vacancies first. Authorize up to 40 thousand additional public service jobs per cohort for 30 quarterly payroll if unemployment persists. These jobs add service output at prevailing productivity and require ongoing appropriations. Food vouchers of 60 per quarter raise low-income food affordability 6 while funded. Prevent overlapping duplicate recipients.
- A civilian compact uses signed confidence commitments totaling at least 106 seats. It lasts two turns and requires a published command review. An independently chaired review costs 5 capital, gains 4 loyalty on lawful compliance and cannot be repeated for four quarters. A reconstruction appropriation of 50 per affected province opens a return offer once routes are safe, with voluntary resettlement if return is impossible.
- Foreign forces can contest contiguous provinces from an existing controlled border. Interior control requires a supplied connection. Theater assignments cannot exceed formation inventory. Detailed theater boundaries follow the province graph. A royal government in exile can return once the capital is restored by settlement. In a peaceful term a standing invitation to regional mediation permits a preventive agreement with the same monitored peace requirements.

## 20 · Constitutional paths and succession

After four quarters on the throne open a constitutional convention for 10 capital and 2 staff. Publish draft, solicit amendments next quarter, vote the following quarter and hold a referendum one quarter later if 140 support it. Campaigners receive a local support forecast. Yes share = clamp(0,100,.55 approval + .25 legitimacy + .20 coalition cohesion + signed endorsement bonuses − rights penalties). A majority above 50 with turnout ≥50 ratifies. Turnout = clamp(0,100,40 + .4 legitimacy − .2 national grievance). Each opposition endorsement adds 3, capped at 9.

A parliamentary charter strengthens courts +10 and oversight +10. A unified royal executive charter allows direct cabinet appointments subject to subsequent confidence and delegated budgeting, raises control 25 and lowers independence 15. A permanent delegation clause adds 15 control and costs 10 referendum points. National Union supports a domestic ownership guarantee, Labor supports indexed benefits, Cities require published terms. Each signed constitutional pact guarantees that bloc’s votes unless its red line is breached. Include Civic and Greens in pact negotiations. The permanent clause requires separate visible consent. With both clauses enacted, a subsequent civil service consolidation statute grants +8 control and −8 oversight after a standard vote. An independent commission can reverse consolidation. Repealing constitutional clauses uses the same convention process. No clause can cancel the current vote retroactively.

The king can obtain full royal executive authority legally through this path. An emergency alone cannot satisfy the charter test. The cabinet still faces elections and can lose office. Full authority confers executive direction within the revised Charter, subject to appropriations, judicial review and lawful succession.

## 21 · Life beyond the first term

Every January review expiring laws, cohort changes, household conditions, outstanding reparations and leadership vacancies. Every fourth year create a new term record without resetting any state. Reuse situations through actor and province substitution with specific eligibility, not identical historic scenes. After a successful national grid program, move to maintenance, access gaps and asset renewal rather than replaying the opening failure. Maintain at least one peacetime development chain per region. If candidates run out, present routine governance and a truthful quiet briefing.

At annual review show objectives against their starting metrics. Diversification tracks largest sector share and manufacturing productivity, order tracks peaceful transfers and court compliance, affordability tracks low-income energy cost share, independence tracks debt service/revenue, equality tracks dispersion of provincial employment, peace tracks treaty compliance and disputed control. Preserve prior definitions if objectives change.

## 22 · Endings, warnings and legacy

A mandatory ending records the loss of the throne or sovereignty. An optional ending offers **Write the epilogue** or **Continue governing**. Declining an epilogue archives the achievement once. Never end simply because a year, age, score or objective was reached.

|Priority and ending|Exact test after settlement|Warning and agency|
|---|---|---|
|1 • The imposed settlement|Ratified surrender transfers government authority, or capital and ≥7 of 12 provinces under foreign control for two consecutive closes with no recognized government in exile.|After first close offer evacuation with a consenting ally, ceasefire or negotiations. A limited lost war with government intact creates reparations and a confidence vote instead.|
|2 • The silent chamber|Loyalty <35, autonomy ≥60, oversight <45 and stability <45 for two closes trigger an explicit intervention ultimatum. At the following close all four persist and no 106-seat civilian compact is in force.|Warn at first close, open civilian talks and lawful oversight review. A signed compact prevents removal and resets the streak.|
|3 • Dissolution of the union|At least 7 historic districts ratify exit under an enacted separation settlement and the successor state abolishes the Crown.|Two-stage provincial consultation and final parliamentary ratification. A renewed unitary settlement with delegated local powers preserves the Crown.|
|4 • The last king|Lawful deposition or referendum abolishing the Crown under §30.|The king has a public hearing. Ordinary parliamentary turnover continues play.|
|5 • Receivership|Arrears remain for four closes and the assembly accepts a Fund settlement explicitly ending the reign through a ratified constitutional transfer.|Display missed payments and a restructuring option every quarter. Ordinary default continues play.|
|6 • Abdication or death|Player confirms abdication twice and transfer occurs, or enabled mortality completes its warning sequence.|Cancel an abdication before confirmation. Apply §28 succession rules.|
|Optional • Full authority|Executive nominations, regulatory delegation and civil appointments active under §28, two consecutive closes with a functioning cabinet and no pending injunction.|Show the charter requirements and risks. Record whether emergency powers were used.|
|Optional • The durable charter|Two regular elections respected after parliamentary reform, independence and press freedom ≥75, no ignored final ruling in eight turns.|Allow continuation or peaceful retirement.|
|Optional • The working kingdom|Eight consecutive closes with unemployment <8%, food affordability ≥70, no arrears and every province grid ≥70.|Report lagging regions. Allow continuation or a development epilogue.|
|Optional • A lasting peace|Signed settlement, all displaced households offered return, no occupation and tension ≤3 for eight closes.|Document territorial concessions and unresolved claims.|

For the coup test, prevention requires **at least one** safeguard. Treat the failure condition as no compact AND loyalty below 35. Recognize exile only if a host agreement is signed before collapse. An exile cabinet can negotiate return, surrender or continue diplomacy with restricted domestic orders. For separation, local grievance ≥85 for four quarters opens an autonomy petition. Offer autonomy (−12 grievance, +20 local spending) or a supervised ballot. Exit requires local support above 60% (grievance minus 20, plus 10 after a rejected autonomy deal). No ballot alone abolishes national institutions.

If multiple mandatory outcomes hold, select the first row and include the others as historical consequences. Mandatory outcomes suppress optional prompts. Check streaks once per committed close and persist them. A fully consolidated example displays 42 + 25 + 15 + 8 = 90 control. Only the actual powers qualify. A successful campaign can continue after achieving it.

Epilogue draws on the starting and closing ledger, peak and trough, chosen objectives, two major decisions and their causal chains. Write distinct institutional, economic, social, democratic, security, diplomatic and human sections. Record who succeeded the player, what happened to Leda, Sami and Olin, and what obligations remain. Preserve an immutable final save and offer history, new campaign or load earlier save. No single victory score.

## 23 · Interface specification

The art direction is a contemporary civil service desk. Use dark blue navigation, warm paper reading surfaces, functional amber deadlines and restrained red for confirmed losses. Use legible mixed case, tabular figures, labeled icons and a clear focus outline. No dependence on portraits, animation or online assets. Prototype with typography and flat province fills.

```text
[Kingdom of Varenna] [Q1 2027] [Treasury] [Free room] [Staff] [Review orders]
Desk        | Briefing / selected dossier            | Deadlines
Map         | Prior quarter receipts                 | Coalition
Economy     | Decision list with category filters    | Active project
Assembly    | Selected proposal and alternatives     | Draft costs
Cabinet     |                                        | Next maturity
World       |                                        | Funding gap
Defense     |                                        |
Archive     | [Previous] [Pin comparison]            | [End quarter]
```

- Main menu offers Continue, New Campaign, Load, Settings and Exit. First run focuses New Campaign. Include the Crown page with family, regency, private letters, Royal Council, oath and institutional powers. Keep draft orders when switching pages. A new campaign uses a new slot.
- Economy contains treasury reconciliation, debt ladder, household groups, sector table, trade and project register. Each figure opens its units, source, previous value, contributors and uncertainty. Assembly contains seat chart, bill timeline, coalition pacts and constitution. Cabinet contains six portraits or initials, advice, opposing view and meeting history.
- World contains partners, treaty clauses, offers and source reports. Defense separates readiness from stocks and equipment ordered from delivered. Archive offers dated filters for actions, votes, promises, people, observations and legacy. Ledger expands every public field from §§4–15. Keep hidden facts private.
- Decision drawer shows current versus proposed values, statutory basis, cap and future obligations. Review highlights conflicts inline, links to affected proposals and lists foregone deadlines. Explicit confirmation can advance with zero orders. No hidden shortcuts to commit.
- Target desktop 1440×900, support 1280×720 and 1024×768 with a collapsible sidebar and scrollable single-column reading view. Text scale 100–175%, remappable keys, reduced motion, keyboard order by reading sequence, patterns plus text for map status. Enter activates focus, Escape backs out. Ctrl+Enter opens review only. Save and quit always reachable outside atomic resolution.

## 24 · Godot implementation map

Godot 4.x standard, typed GDScript, desktop first. Pin the actual editor build in the repository when implementation begins. Use Control scenes for UI and a separate Node2D map inside a viewport, or draw the polygons in a dedicated Control. Keep simulation objects independent of scene tree, frame rate, local time and rendering. No network, model, external service or external database required.

```text
res://
  app/       Main.tscn, CampaignSession.gd, Settings.gd, Router.gd
  domain/    WorldState, StateFactory, Order, Reservation, Posting, Observation
  sim/       TurnResolver, Calendar, Budget, Economy, Trade, Society, Politics
             Actors, Diplomacy, Logistics, Conflict, Projects, Events, Endings
  content/   manifest.json, narrows/v1/{scenario,regions,edges,actors,parties,
             sectors,agreements,orders,events,dialogue,endings,strings}.json
  io/        ContentRegistry, SaveStore, Migrations, ReplayLog
  views/     Setup, Desk, Ledger, ProvinceMap, Assembly, Cabinet, Foreign,
             Defense, Archive, OrderReview, Legacy
  tests/     fixtures/, run.gd, scenario_checks.gd, replay_checks.gd
user://      slots/<campaign_id>/, settings.json, packs/
```

Main → CampaignSession → read-only query projections → views. Views emit intent to session. Session calls pure validation, then TurnResolver on a detached state. Return result, checks and receipt list. Publish state only after validation and persistence. Views listen for draft_changed, turn_committed, report_ready and save_failed. Domain modules do not call UI or save files.

|Interface|Contract|
|---|---|
|Registry.load_pack(path)|Parse manifest and definitions, resolve references, report all file/field errors together.|
|StateFactory.create(pack, leader, seed)|Construct independent state, apply biography once, initialize prior series, flags and election calendar.|
|Queries.project(state, viewer)|Return only facts, observations and available actions known to that viewer.|
|Planner.preview(state, orders)|Return cash/staff/capital reservations, deadline risks, conditional dependencies and errors. No draws.|
|TurnResolver.resolve(snapshot, plan)|Resolve §§8–15, return candidate, posting journal, observations, receipts, endings or errors.|
|SaveStore.commit(candidate)|Write and verify candidate, rotate backups, publish committed revision.|
|Narrative.compose(projection, locale)|Select authored lines using visible facts and cached variant IDs. No changes to simulation.|

**Ownership.** Budget alone posts money. Economy owns output and CPI. Trade owns deliveries and FX requests. Logistics owns edge allocations. Politics owns laws and party status. Actors own personal memory. Events request approved effects through the owner. Endings reads final state and updates streaks. Never edit another system’s field through arbitrary content paths.

## 25 · Data and authoring contract

Use lower-case stable string identifiers with namespaces (province.02, party.green, order.i01). Display codes are localizable separately. Instance IDs derive from campaign, creation turn and monotonic counter. Store ordered arrays for explicit priority. Sort dictionary keys before evaluation and serialization. No shared mutable definitions. Validate required fields, bounds, enum membership, references, duplicate IDs, missing translations, expired targets, impossible dependencies and dialogue exits.

|Record|Required data and relationships|
|---|---|
|Campaign|schema, pack/version, revision, leader, seed, stream states, turn, phase, next ID, objectives, history references|
|Nation|treasury, principal lots, FX, sectors, indicators, laws, parliament, institutions, military, provinces, foreign relations|
|Province|geometry key, owner, controller, adjacency, cohorts, service levels, sites, stock, current projects, open claims|
|Actor|identity, office, alive/active, background, values, competence, knowledge, goals, directional relations, memories|
|OrderInstance|definition/version, target, terms, signing turn, dependencies, reservations, status, cause IDs|
|Contract|parties, type, schedule, obligations, termination, breach, related project or treaty|
|Posting|unique id, turn, currency, amount, account, direction, recognition, source, reversal reference|
|ScheduledEffect|due turn, stage, target, condition, approved operation, source, occurrence, consumed|
|Fact and Report|private fact ID, date, viewers, source family, confidence, claim, verified outcome, public text key|
|Outcome|streaks, warning history, candidate endings, acknowledged milestones, final cause and legacy facts|

Illustrative valid JSON for one authored order. Amounts use million units in authored files. Convert once on loading. Report missing referenced definitions before allowing a new campaign.

```json
{
  "id": "order.i01",
  "version": 1,
  "display_code": "I01",
  "title": "Sign the Venn grid contract",
  "target": "province.02",
  "authority": "law.grid_appropriation",
  "requires": [
    ["has_permit", "province.02"],
    ["project_absent", "project.venn_grid"]
  ],
  "conflicts": ["order.o01"],
  "staff": 3,
  "reserve_m": 150,
  "on_approval": [
    ["start_project", "project.venn_grid"],
    ["fulfill", "promise.green_grid"]
  ],
  "benefit": "Expand domestic power and reinforce Venn.",
  "risk": "Freight delays can postpone commissioning."
}
```

The reservation is converted into the project deposit by start_project. Never post both. For a condition such as a strike use the following structure.

```json
{
  "id": "event.daran_ballot",
  "phase": "close",
  "requires": [["grievance_gte","province.06",75],["trust_lt","actor.din",40]],
  "cooldown": 4,
  "priority": 60,
  "deadline_offset": 1,
  "choices": ["order.mediate","order.insure","order.decline"],
  "default": "order.decline",
  "on_timeout": [["schedule","event.daran_stoppage",1]]
}
```

Define union chair trust as the union trust alias for this scenario. Mediation costs 30 and 2 staff, succeeds at trust ≥30 or a signed wage pledge, reduces grievance 8 and adds 6 trust. Insurance uses §19 and postpones the ballot one quarter. Refusal and timeout both schedule the same stoppage exactly once. Recheck resolution before it fires. An active stoppage reduces Daran manufacturing delivery 15% for one quarter, then reopens mediation.

Content grammar permits typed comparisons, all/any/none, tagged queries and a whitelist of domain operations. Limit recursion and reject same-turn scheduling cycles. Add scenarios by supplying a manifest, starting data, graph, strings, objectives and test fixtures. Separate mods by namespace. Data packs cannot execute scripts. Require explicit override declarations and pin the enabled pack list per save. Package external JSON in exports and test loading from a clean build.

## 26 · Persistence and long campaigns

Use one folder per campaign with manual slots, last three autosaves and a last-known-good manifest. Keep full state, not only visible reports. Include open negotiations, forecast contracts, court and election clocks, signed promises, unspent stock, foreign facts, active occupation streaks, history, speaker status, cooldowns and exact draft orders. Serialize large integer identifiers and RNG state as decimal strings. Use explicit integer conversion after parsing checked numeric fields.

Run logic on named deterministic streams (events, actors, narrative). Record seed, algorithm version, stream positions and outcomes. Save selected text variants. A replay at a pinned engine and content version requires identical initial data, command sequence and draw order. Do not guarantee identical results across engine upgrades without replay tests.

Save to a temporary same-directory file, reopen and validate, then replace the slot and update manifest last. On failure retain prior slot and retry option. On load verify schema and pack versions, migrate a copy in ordered steps and reject missing authoritative data with a precise message. Never silently invent debt, commitments or pending effects. Keep settings separate. Offline saves are inspectable by their owner. Information hiding is a presentation rule.

Archive immutable annual history chunks, retain all unresolved references and exact quarterly aggregates. Keep recent eight quarters in memory with lazy loading for prior detail. Store proposal descriptions as accepted, so later edits cannot rewrite history. Test turn 400 and 1000 without integer rollover, unsupported dates, repeating dead speakers or runaway event queues.

## 27 · Verification and balance

Acceptance cases below are test specifications. They do not imply that code exists.

|Fixture|Expected result|
|---|---|
|Opening ledger|12 provinces total 18400k people, 9 sectors total 82000 annual and 7722k jobs, 210 seats, 112 coalition, 17 internal land links, 60680 principal.|
|No orders t1|Cash 2389.8 before any separately authorized extraordinary postings. Interest 810.2. No implicit loan.|
|§18 signed bundle|Cash 2079.8, 6 staff used, one deposit and three outstanding installments. Next-turn effects remain pending.|
|§18 financed bundle|Cash 2799.8, new debt 600, same baseline revenue. New coupon starts t2.|
|Combined invalid orders|P01+P02 and I01+O01 rejected. M01 needs I01. No state or RNG change on refusal.|
|Map|Every province reachable at start. Closing all links to 02 suspends the work installment and conserves inventory. Reopening restores delivery.|
|Parliament|105 fails, 106 passes, 139 fails amendment, 140 reaches referendum. Greens leaving removes 26 government seats.|
|Memory|Name containing brackets remains literal. Experience bonus occurs once on creation, never on loading. Dead speaker replaced by successor.|
|War|One close of occupied capital and seven provinces warns. Two without exile end play. Five provinces alone do not.|
|Coup|Set loyalty 34, autonomy 60, oversight 44, stability 44 at two consecutive audits. Ultimatum appears. A compact at the third prevents termination. Without it the coup ends play.|
|Full authority|All three capabilities active for two closes prompts once. Continuing preserves all liabilities. A pending injunction blocks the prompt.|
|Endings collision|Surrender with removal outranks simultaneous coup. Both appear in history. Abdication can be canceled.|
|Persistence|Save before claim expiry, project delivery and election. Reload then compare next 12 quarters to uninterrupted run, including RNG streams. Corrupt latest slot, restore prior slot.|
|Information|A false report cannot expose its true private fact. Repeated meetings cannot change meters. Hidden data absent from map and tooltips.|
|Long run|200 seeded campaigns per policy style, including empty orders, deficit spending, consensus, centralization and infrastructure. Track distributions, failures, deadlocks, recurring scenes and survival by background.|

For balance, review whether a choice dominates across most starts, whether every career has a valuable opportunity by t4, whether ordinary competent play can avoid an opening default, and whether all exit paths have preceding visible choices. Compare identical seeds. Investigate any negative stock, duplicated posting, broken budget identity or unexplained jump immediately. Never tune a ledger identity to make a plot happen.


## 28 · Royal government and succession

### Constitutional Charter of Varenna • playable articles

The unitary kingdom delegates regional administration by national statute. Charter > statute > authorized decree > administrative instruction. A treaty requiring a legal change waits for implementing legislation. Each action queries the version in force when signed and again when performed. A later amendment cannot rewrite a completed act. Courts decide pending rights under the transition article of the amendment.

|Chapter and article|Operative constitutional text|Gameplay consequence|
|---|---|---|
|I · 1|Sovereignty rests with the nation. The kingdom is unitary.|One chamber and one national law register.|
|II · 12|The Crown convenes the Council, requests reports and addresses the nation.|Audiences, visits and honors within existing authority are personal. Honors require a published register.|
|III · 21|Succession follows lawful descent and registered collateral lines. Incapacity requires judicial certification.|Apply §28. A regent cannot alter succession.|
|IV · 32|Equal protection, speech and due process bind public authorities.|Court can stay an incompatible order. Clemency after final judgment requires Justice advice and reasons. It cannot erase the judgment.|
|V · 38|The Assembly votes appropriations and laws. A reasoned royal return is permitted once.|A lawful second passage enacts automatically.|
|VI · 42|The king appoints a prime minister who must obtain 106 votes within one month.|Cabinet confidence is distinct from royal succession.|
|VII · 55|The judiciary decides disputes free of royal instruction.|A referral may ask a question of law. The king cannot select a result.|
|VIII · 63|Public money requires appropriation, published accounts and independent audit.|Commissions can investigate. They cannot authorize payment.|
|IX · 71|Provincial powers derive from national statute.|Local permits and administrative appeal apply equally to palace projects.|
|X · 82|Constitutional command operates through responsible ministers.|Parliament authorizes war, with the temporary exception in §15.|
|XI · 90|Emergency acts require a documented cause, scope, expiry and legislative review.|A missing sunset invalidates the act.|
|XII · 101|A change to the Charter requires 140 votes and a referendum.|Each clause has its own effective date, powers gained, powers lost and transition rules.|

### What power actually changes

Maintain a registry of capabilities with holder, co-signers, veto, override, scope, legal source, review body, effective dates and revocation. Five readings describe the reign. Legal authority lists powers. Practical authority reports fulfilled lawful directions / due lawful directions over four quarters, undefined when none due. Personal authority reflects the median professional respect of active institutional principals. Dynastic legitimacy starts at 70 and changes on recognized succession (+3), independent household audit (+2 annually) or substantiated family abuse of office (−8). Administrative capacity derives from funded, qualified offices. Scores alone grant no rights.

The ceremonial settlement removes cabinet direction and discretionary return while retaining consultation. The balanced settlement preserves the starting rights. The executive charter transfers nominations and direction of national strategy. Permanent delegation assigns executive regulations within an appropriated envelope. Consolidation transfers senior civil appointments under qualification review. Full authority requires all three active capabilities and the two-close stability test in §22. Repeal removes the associated powers. The control index is descriptive. Parliament retains appropriations and courts retain review. No emergency equals permanent delegation.

### People who can refuse

Royal secretary schedules audiences. A five-member Royal Council gives advice on long-term trade-offs and records dissent. Its seats represent law, provinces, public finance, external affairs and service delivery. The household cannot bind the Treasury. The prime minister can decline sponsorship. For each important request evaluate competence of office, legal scope, explicit red lines, mandate, expected constituency effects and trust in that order.

For E02 Labor asks to exempt clinics. Accept a saving of 40 instead of 60 per quarter and limit the administrative penalty to 3, or seek a full cabinet vote. For R01 Energy demands a conflict declaration before countersigning. For P02 Justice requires publication of the tender. The §18 reference package remains valid. Retain the original offer version and describe each counter before confirmation.

**Negotiating a tax bill.** Tal proposes +2 points next quarter. Finance requires at least 100 net quarterly receipts. Labor demands a 60 credit for affected households. At fixed taxable consumption 10000, +1 raises 100 gross and 40 net after a credit. +2 raises 200 gross and 140 net. An alternative +1 with a documented 60 offset meets the fiscal floor. Offer a phased timetable, an expiry, and an audit after two quarters. Actual collections respond to consumption. Store the forecast vintage. A signed cabinet package still requires the chamber.

Use the same sequence for pacts, union settlements, foreign treaties and household arrangements. Disclose interests when volunteered, exchange clauses, identify provisional common ground, seek authority, sign or walk away, review performance. Each new round must change a clause or seek new evidence. Silence never consents. Personal agreements omit political bargaining scores. A relative's refusal ends that request.

### Royal agenda

Six major engagements per quarter, two per month. Cabinet strategy, mediation, provincial travel, a summit, a commission hearing or a protected family evening can each reserve one. A single visit may cover related matters when disclosed in the same itinerary. Reading, routine questions, calls and ordinary family moments remain free. Staff and engagements are distinct. One action may consume both. Keep §18 orders staff-only unless the king personally leads an additional engagement.

Delegate to Tal, minister, secretary, adult consenting heir or named envoy with mandate, permitted concessions, deadline and escalation instruction. The delegate can report, counter within bounds or return for authority. No delegation of the oath, personal assent, abdication or a private relationship. A genuine interruption offers postpone, delegate, decline or displace a named appointment and shows who must be informed.

### Courts and independent checks

Administrative courts hear individual acts and permits. Supreme Court settles ordinary appeals. Constitutional Court reviews validity. Prosecutors assess admissible evidence independently. The national auditor traces expenditure. Parliamentary committees hear witnesses. The electoral commission certifies results. Judges have tenure, doctrine, prior rulings and recusal rules. A conflict requires an alternate. For each claim evaluate standing, competence, procedure, protected rights and statutory remedy in order. Where lawful readings differ, select the panel majority by recorded precedent and doctrine, with written dissent.

Month 0 filing → month 1 admissibility and possible interim stay for irreversible harm → month 2 hearing → month 3 reasoned judgment. One reasoned extension up to three months. A stay freezes only challenged acts. Cure, appeal within a month where permitted, compensate, repeal or comply. No appeal of final constitutional judgments. Record affected order versions and all remedies. Judicial independence influences pressure events and credibility, never a direct probability of a favorable judgment.

### The two signatures

**Constitution in force on accession.** The king is head of state and chairs the Council of Ministers. Prime Minister Iven Tal leads Civic Renewal and answers to the Assembly. You inherit the Crown. Tal's coalition won the December election. The late queen promised to respect its programme. Her signature appears on the contested energy annex. In the first week, decide whether to release her working papers, request a court-supervised review or preserve family privacy until a scheduled hearing. Keep the annex and her private letters as separate records.

|Act|Who initiates and who can stop it|
|---|---|
|Royal audience, address, household appointment, request for information|King alone within the household appropriation. An address cannot enact a policy.|
|Cabinet appointment|King chooses from nominees with demonstrated confidence. A minister requires PM concurrence. A failed nomination leaves a deputy.|
|Budget, taxes and ordinary bills|Cabinet sponsors, chamber votes, king assents or returns once with a recorded objection. A second lawful majority passes automatically. Courts retain review.|
|Treaty, procurement, project or emergency order|King directs negotiations. Responsible minister countersigns, Treasury validates and any required ratification still applies.|
|Dissolution|Only after the failed confidence process, certified by the court. No dismissal of an inconvenient majority by personal order.|
|Succession and royal finances|Charter and independent audit bind the household. Private money cannot silently cover a public deficit.|

For every order show “You can sign”, “Needs a minister”, “Requires a vote” or a concrete legal barrier. Each ordinary ministry supports a lawful proposal in its adopted programme unless a recorded red line applies. Outside programme, accept at minister trust ≥55 with funding and no red line, otherwise offer amendment or parliamentary instruction. E02, R01 and P02 require the separate clearances above. The other opening options have programme consent, subject to their printed requirements. Resolve objections before cash moves. A new cabinet may change the programme, never erase an existing obligation.

**Separate political constituencies.** Approval in §10 measures government performance. Crown confidence starts at 63, household cohesion 58, dynastic legitimacy 70 and institutional control 42. Government approval drives legislative elections. Annual Crown confidence moves 15% toward the mean of national legitimacy and mean provincial trust. Add 3 for honoring an adverse constitutional ruling and subtract 6 for publicly favoring a party during elections, once per incident. A broken royal promise costs 5 Crown confidence plus the affected actor's ordinary memory adjustment. Royal staff costs 8 per quarter inside the existing 300 other line. Household private cash begins at 12 in a separate account. A public grant requires appropriation, disclosure and audit.

**Family and succession.** Use the explicit biography in §3. Photographs follow confirmed relationships. Lina is 18 when the king is at least 38, otherwise omit that option. Teo is 9. Further children or adoption require an authored family scene and explicit consent. Succession follows eldest eligible child, then younger sister Elin, then Ren. Family chart records age, eligibility, renunciation, relationship, consent to duties and public recognition. Elin is six years younger than the king. No claim disappears because a sibling disagrees. Separate family affection from support for the institution.

At each annual review verify birthday updates and resolve voluntary retirement, schooling and invitations. Offer the heir responsibility, private study or a public service placement. Two completed placements yield readiness for official duties. Readiness changes advice and public confidence, never lawful birth order. A minor successor has a regency until age 18. At accession of a minor, the Assembly confirms an eligible adult regent by 106 votes, with a court-appointed interim council pending consent. A regent cannot rewrite succession. An incapacity finding requires independent certification, court review and 140 votes, reviewed each quarter. Temporary regency keeps the campaign alive through correspondence, hearings and recovery. An unresolved succession goes to a public Charter hearing within one quarter, with the state continuing under caretaker rules.

Default campaign follows this king. Mortality is off unless enabled at setup. In longevity mode ask at a late-reign jubilee whether to retire or continue, without compulsory exit. Optional mortality uses a documented health storyline with at least two quarters of warning and a succession briefing. On death or abdication, offer an epilogue and, where a lawful heir exists, a separate dynasty continuation save. Preserve state, personal history and contracts. Create a fresh playable person with the heir's actual experiences. Never transfer another person's private favors or replay Mara's funeral.

**A family scene after the election.** If the king asked Elin about the chair, she knocks before the first reception. “I'm happy to open the hospital. I'm not going to stand in front of a ward that still has no electricity and tell them it's finished.” Use this line only if the ward is still without reliable service. If operating, she asks to visit after the photographers have left. Let the player consult the ward, replace the reception with a working visit or respect her refusal. Her decision matters even if no newspaper learns about it.

### The kingdom before the player

|Year|Institutional inheritance|How it returns|
|---|---|---|
|1924|House Arven accepts a national assembly after the union of the coastal and inland provinces.|The coronation oath recognizes both constituencies.|
|1948|Provincial compact protects local permits.|A parliamentary majority cannot skip land consent.|
|1967|Emergency military council governs during a royal incapacity.|Regency safeguards and veterans' influence.|
|1978|Keld concessions finance the royal development trust.|Mineral royalties and disclosure hearings.|
|1989|Elected governments regain budget initiative.|Tal cites this precedent when refusing an unfunded order.|
|1996|A border conflict leaves displaced families and the maritime claim unresolved.|Mera mediation includes fishing rights and family return.|
|2003|Industrial privatization preserves long leases.|Buyout costs and competing ownership claims.|
|2009–2026|Bank collapse, Charter reform, refinery closure and port scandal.|The king knew some witnesses before accession.|
|2027|Mara dies after the election. Her son inherits the throne and a divided cabinet.|The first speech determines how publicly the king shares responsibility for the cabinet pledge.|

**Inherited conditions.** Reference start uses the audited §7 figures. In variable mode commit three independent seed selections at creation, with a maximum of one severe burden. Finance draws normal, Meridian watch or hidden guarantee of 180 payable only on a verified default. Grid draws normal, a spare delaying the first outage or a failed relay requiring 35 of maintenance. Foreign affairs draws ordinary, a Mera invitation or a Sela winter reservation reducing available supply by 10. Severe flags are guarantee, failed relay and winter reservation. Reject incompatible combinations before committing. Write clues to bank minutes, depot logs and supplier correspondence. The Treasury must report known contingent risks. Reconcile actual payments when triggered. Freeze selected facts across saves and never increase adversity in response to successful play.

## 29 · Extended simulation and production scale

The opening tables are canonical totals and the 12-area test fixture. The following rules specify how to expand them. Detailed records roll up to the same totals. Run only one calculation for any given quantity. Choose the simulation profile once at campaign creation and retain it through a save.

### Monthly clock and journal

Quarter t owns months 3t−2 through 3t. A signed order carries a specific effective month. At review forecast the minimum cash across all three months. A March receipt cannot pay a January invoice. Split recurring quarterly amounts evenly in integer thousands, assign the residual to month three. Deposit and one-off actions settle in month one unless dated otherwise. The t3 note matures in September. Coupons accrue monthly on principal held at the opening of the quarter under the reference terms. New borrowing starts accruing next quarter. Convert a quarterly growth multiplier g to g^(1/3) per month. Apply one-off index changes once and quarterly political rules at close only.

1. Freeze a plan and its dependencies. Month one resolves parliamentary and diplomatic permissions due that month. Apply effective orders only after authorization.
2. Settle dated obligations and financing. Dispatch contracted imports and stocks. Allocate power, route capacity and inputs. Compute output, payroll, consumption, banking positions, trade and project deliveries. Book statutory taxes on the dated assessment schedule. Accumulate quarter totals.
3. Reconcile cash, stock, loans and foreign exchange. A legally urgent hearing, incapacity or treaty ultimatum can pause at this boundary. Save a pending checkpoint containing month, completed stage, draw counters, allowed response IDs and unposted entries. Resume exactly once. No change to earlier months or unrestricted redrafting.
4. On month three compute quarterly aggregates, rate decisions, actor commitments, delayed effects, electoral and royal reviews, and endings. The §8 commit remains atomic at the quarter level. Keep the last committed save until a paused quarter safely finishes.

A posting group has one ID, source order or external cause, due and settled month, debit and credit lines per currency, recognition class, instrument and reversing ID. Debit totals equal credit totals per currency. Translations use paired FX clearing accounts. A reservation changes spending room only. Paying Rell 150 debits public work in progress and credits cash, with reciprocal contractor entries. The fiscal report recognizes capital expenditure once under the game's budget convention. The historical archive retains assessments even when unpaid.

### National accounts and economic feedback

Use one accounting period per month and one published quarter per three months. The base year is 2026. Hold the opening household basket and production prices separately. Use physical lots, persons, thousands of crowns and basis points internally. Where balance tests use millions below, multiply by 1000 once at import. The opening budget is a cash forecast. Actual budget execution, economic activity and asset values each have their own ledger.

**Production and prices.** For sector s record output quantity q, domestic basic price p, intermediate quantities x and landed input prices w. Current gross value added = Σ(pq − Σwx). Constant-price value added uses the same realized quantities at base prices. Add product taxes less subsidies once at applicable current and constant rates for market-price GDP. The §10 opening allocation already includes allocated net taxes. Subtract those allocations before adding the national tax line. Investment enters when work is delivered. Transfers, loan proceeds and existing asset sales do not generate output. Inventory changes use transaction-period prices, with holding gains separate. GDP deflator = 100 × current GDP / constant GDP when denominator positive. For missing denominators display unavailable.

**Independent audit.** Calculate household final consumption + government final consumption + gross fixed capital formation + inventory change + exports − imports. Reconcile with production GDP and separately with compensation + gross operating surplus + mixed income + net taxes on production and imports. Classify each transaction by purchaser and use. Record domestic inputs once as intermediate use. Report a nonzero residual with transaction IDs. Fail closed on unexplained differences above one internal unit. Do not create fictitious sales to close the accounts.

Opening quarterly calibration in millions is 12900 consumption + 3900 government final purchases + 3950 fixed investment + 150 inventory + 5000 exports − 5400 imports = 20500. Income check is 11000 compensation + 6500 gross surplus + 1400 mixed income + 1600 net taxes = 20500. These are national accounts. The cash budget also includes transfers and interest. A Venn deposit is a prepayment until equipment passes title. Store a delivery certificate before recognizing fixed investment and match imported components to the import register.

**Household prices.** Use fixed basket weights food .28, rent .24, energy .12, transport .12, other .24. CPI = 100 × sum(weight × current price/base price). Retain province and income-group baskets, rebasing annually with a linked overlap month. A 10% energy-only increase gives CPI 101.2, even if domestic output prices stay flat. Report annual change against month m−12. Food and rent use their own subindices. Real wages deflate nominal pay by local CPI. Track median real disposable income, poverty share below 60% of the opening real median, debt service and unmet essentials by cohort.

**Market clearing.** Month m starts with last posted prices, open orders, capacity and stock. For each tradable good calculate landed price = foreign quote × FX × (1 + tariff fraction) + freight. Apply tariff to customs revenue once. Allocate delivered inputs using §29. Each sector posts next price using capped partial adjustment. Let u be unit cost including wages and energy, k the target markup (initial .12), d confirmed orders and y available supply. Update p_next = p × (1 + clamp(−.06,.08,.25 × (u × (1+k)/p − 1) + .04 × clamp(−1,1,(d−y)/max(1,d)))). Use last valid cost at zero output. Contract prices hold until renewal. Record unfilled demand separately from sales. No simultaneous repricing until convergence. Firms adjust employment next month within funded payroll, skills and labor supply.

**Two-stage example.** A mill has orders for 100 lots, capacity 110 and only 24 electricity lots at .30 per steel lot. With all other inputs sufficient, deliver 80 steel lots. At price 10 and intermediate cost 6 per lot, value added is 320. If a shipment restores capacity to 100 sold lots, it becomes 400 at unchanged prices. Never apply a second outage penalty. A downstream order using that steel waits for the next inventory release.

**Balance sheets.** At inception the Treasury holds cash 2800, receivables 900, public enterprise equity 8400, land 9000, infrastructure 42000 and buildings 7600. Debt 60680 and other payables 820 imply assets 70700, liabilities 61500 and net worth 9200. Payables are due t5–8 in four 205 installments outside the opening cash test. Track pensions, development fund holdings, contract commitments, uncalled guarantees and contingent rescues in dated schedules. A recognized claim moves from contingent to payable once. Mark assets as liquid, restricted or nonmarketable. An asset sale releases cash and removes carrying value. Only the difference enters gain or loss. Depreciate commissioned infrastructure over 360 months and buildings over 480, with land excluded. Cancellation impairs stranded work only after valuation. Consolidating a controlled enterprise removes reciprocal balances and the parent's equity investment against the subsidiary's equity. Keep the royal household's private estate outside public accounts.

**Budget calendar.** Q1 publish audited execution, carryovers, forecast errors and the debt ladder. Q2 ministers submit minimum obligations and up to three ranked expansions by programme. Q3 Treasury presents baseline, adverse and proposed appropriations with monthly liquidity, staffing and distributional tables. Q4 committee, floor vote and assent establish the next year. A supplementary bill specifies source, displaced spending and expiry. A cut cancels uncommitted authority first. An unpaid lawful invoice becomes an arrear. Show authorized ceiling, commitments, accrued cost, cash paid and remaining authority together. The provisional budget honors legal obligations while deferring new programmes.

**Enterprise network.** Model 24 major firms individually in the full pack, with remaining businesses grouped by sector and province. Every firm has ownership shares summing to one, management, sites, suppliers, bank loans by vintage, workers by skill, order book, assets, prices and cash. Deduct its workers, output, imports and deposits from the aggregate residual. Link Rell Works to Industrial Bank, Isel Marine to Meridian, Marel Freight to Continental. If Rell loses a contract, recalculate liquidity, invoice aging and orders before job effects. A late invoice alone cannot force bankruptcy. Political influence requires a documented relationship, public position or lobbying meeting.

**Credit example.** A bank creates a 100 loan and matching deposit. Spending moves deposits and, for an interbank transfer, corresponding reserves. Repayment of 20 reduces principal and deposits by 20. After 90 days impaired on the remaining 80, provision 32 once. A subsequent write-off consumes the allowance before any new loss. Public guarantees cover only contractually eligible loss net of recovery. Record simultaneous state and bank claims. If a rescue transfers ownership, create a public equity asset at fair value and expense any unsupported transfer. Apply explicit contract service in place of §10's placeholder household service rate.

**Productivity.** Every year calculate constraints in sequence. School completions feed technical places, then trained cohorts enter jobs after the programme duration. Effective adoption = min(qualified staff/required, funded equipment/required, licensed access, reliable power fraction), clipped 0–1. Add up to .5% to next year's relevant productivity per commissioned technology cohort at full adoption. Research requires four consecutive funded quarters and a participating employer before its first review. Do not add a second generic skill gain for the same project.

**Feedback contract.** Every dependency has source quantity, unit conversion, destination owner, lag, caps, recovery and cause. Imports affect costs on delivery, then quotes next month, basket on actual sale, wages on negotiation, spending when paid and tax on assessment. Lost income affects votes through household outcomes. Only separately evidenced political conduct can add another trust effect. Pass monthly realized aggregates to §10 quarterly reviews. In full mode the sector demand forecast is an order estimate, replaced by actual orders as they arrive. Price changes come from physical costs and baskets. The compact fixture may use proxies for unavailable contracts, with an explicit provenance marker. Never combine both paths.

### Economic actors

Track households by province and income band, each sector's firms by ownership, government, monetary council, external counterparties and five banks. Aggregate minor firms. Household monthly resources = wages + transfers + distributed profits − taxes − debt service. Attempt necessities first, then spend 80/65/50% of remaining resources by low/middle/high group. Deposit residual savings. Draw deposits before recording unmet needs. Firm operating cash flow = receipts − intermediate inputs − wages − interest − taxes. Two loss quarters trigger a refinancing review. Three unpaid payroll months open restructuring with worker claims. Invest up to 25% of positive retained cash where utilization exceeds 85% for two quarters and financing is available. Separate sales from value added.

|Bank|Principal exposure|Loans / liquid assets / deposits / equity, millions|
|---|---|---|
|National Commercial|Government suppliers|5000 / 900 / 5300 / 600|
|Varenna Industrial|Factories|4000 / 700 / 4200 / 500|
|Agricultural Credit|Harvest and fertilizer|2200 / 500 / 2400 / 300|
|Meridian|Housing|3600 / 500 / 3700 / 400|
|Continental Finance|Trade and FX|3000 / 800 / 3400 / 400|

Initialize matching borrower obligations and depositor balances. Monthly interest = performing principal × annual rate / 1200 in percent units. Price new credit at policy rate + 3 points + 0.25 per point of impaired loan share. Missed payment ages 30 days per step. At 90 days mark impaired and provision 40% once, reducing net assets and equity. Reversal requires recovery. Equity/net loans below 8% restricts new lending to replacements. Liquid assets/deposits below 10% opens liquidity review. Negative equity triggers recapitalization, transfer or resolution hearings. A guarantee remains contingent until called. Separate bank losses from actual government assistance. Do not add modeled interest to an existing proxy charge for the same debt.

### Physical production

Split the nine sectors into 19 children using these percentages for opening value added and employment. Agriculture → crops 80, fisheries 20. Manufacturing → food 25, steel 20, machinery 25, chemicals 15, defense industry 15. Construction → building 70, materials 30. Market services → banking 25, retail 50, tourism 25. Energy → electricity 60, hydrocarbons 40. Mining and transport stay intact. Public services → health 55, education 45. Technology remains one sector. Use largest remainder within each parent.

Physical goods are electricity, crude oil, gas, coal, grain, prepared food, steel, cement, machinery, fertilizer, electronics and industrial chemicals. Store milli-units per good. Define a standard lot independently for each good. A base production lot uses the following nonzero coefficients. Other entries default to zero. Import missing goods through contracts.

|Output lot|Input lots|
|---|---|
|Grain|.10 fertilizer, .05 machinery services|
|Food|.70 grain, .10 electricity|
|Steel|.40 coal, .30 electricity, .50 domestic ore service|
|Cement|.20 coal, .15 electricity|
|Machinery|.50 steel, .10 electronics, .15 electricity|
|Fertilizer|.40 gas, .10 electricity|
|Electronics|.20 chemicals, .20 electricity|
|Chemicals|.35 oil, .15 electricity|
|Thermal electricity|.40 gas or .50 coal per lot, select a single plant recipe|

Ore and machinery services are capacity constraints. Fulfill other inputs from opening stock and arrivals. Post new production at close for the next step. Electricity clears within the month using available fuel, never carries over. §10 energy reserves represent fuel equivalent. Maximum feasible lots equal the minimum of demand, installed capacity, labor and each available input divided by its coefficient. Allocate scarce inputs proportionally within legal priority bands. Closing stock = opening + output + imports − actual consumption − exports − spoilage. Use this physical constraint in place of the corresponding aggregate shortage multiplier. Calibrate baseline lots and opening stocks from the scenario pack before enabling the full model.

### Map and world

Full profile subdivides each of the 12 historic areas into three playable provinces (36). Original ID identifies the parent district. Sub-IDs .a/.b/.c represent seat, secondary town and hinterland with initial population shares 50/30/20%. The seat holds the named site except ports and frontier crossings which use the coastal or border child. Inherit rail and road capacity once, never triple it. Connect a–b and a–c internally, and choose one crossing per historic edge. Define eight administrative regions by grouping 01+02, 03+04, 05+06, 07+08 and one region each for 09–12. Use 12 district seats and eight secondary cities. Seven of twelve occupation checks use districts controlled through at least two children. Capital also requires Lyr.a. In the full profile, separation ballots aggregate the three child populations in each district. Regional assemblies exercise delegated powers under one national legislature. No constituent state has sovereign powers.

Eight maritime areas comprise West Roadstead, East Sound, Inner Gulf, Outer Gulf, Mera Channel, Oris Passage, Northern Shelf and Southern Approach. Connect both coastal zones to Inner Gulf, then Outer Gulf. Branch west to Mera Channel, east to Northern Shelf and south through Southern Approach to Oris Passage. Retain §5 as the compact test graph. Map modes include borders, population, poverty, employment, output, infrastructure, energy, industries, resources, elections, Crown standing, trade, diplomacy, defense and intelligence.

Production target is 30 foreign governments. Oris, Astrava and Haijin form the three global powers. Sela, Karsin, Tovan, Mera and maritime neighbor Belune are five immediate neighbors. Add four regional powers and eighteen peripheral states. Six trade partners are a subset. Split Outer Markets shares when actors activate. Keep total exposure at 100%. Astrava offers energy and industrial cooperation for alignment. Haijin offers commercial infrastructure for market access. Belune wants neutral shipping. Regional bodies are the Gulf Council, Aven Reserve Fund, Maritime Court, Development Bank, Energy Forum, Transit Commission and Trade Assembly. Require a charter, budget, consent rules and dispute process before any body can act. Start with named essential states and aggregate unbuilt actors.

### Politics, institutions and strategic command

Civic Renewal comprises reformists 24, social liberals 18, national conservatives 16, regional members 14 and establishment 14. Divide its 86 seats exactly. Use §11 support per faction with +10 for its own priority and −15 on an opposed issue. Priorities in order are competition, rights, domestic control, regional access and cabinet stability. Sum faction votes in place of the party calculation. At two factions below 35 trust call a party congress. A majority of party seats may replace Tal. Leadership contests, withdrawals, splits and mergers transfer seats with a signed record. The king has no party vote. A change of leadership requires a new confidence check.

Constitutional choices concern royal discretion, responsible government, delegation and devolution. The country begins unitary. A strong parliamentary settlement preserves ceremonial duties and consultation. Centralization can transfer executive appointments to the Crown. Temporary technocratic or caretaker cabinets continue under the same Charter. A republic or rival dynasty ends this king's reign. No silent change to a presidential player role.

The strategic desk separates army, navy, air service, territorial defense, logistics, industry and civilian administration. Assign each budget line once from the defense envelope. Store service-specific readiness, crew, deliveries, maintenance, interoperability and recovery needs. Preserve §15 theater-level resolution. Track displacement, veteran support, reconstruction contracts and postwar employment even after a favorable peace. A limited defeat can cost Tal his position and leave the king to negotiate reconstruction.

### Policy and negotiation workbench

Five catalogs cover standing policies, situational measures, national programmes, institutional decisions and personal scenes. Assemble E12 by choosing eligible province, industry, public/private/mixed ownership, treasury/loan/partnership financing, small/medium/large/strategic scale, workforce plan, local/licensed/imported technology and phased/standard/accelerated timetable. Validate permits, price quotes, legislation, foreign approval and capacity before presenting terms. Every choice comes from authored alternatives.

Base factory cost 200 × size (1/2/4/8). Technology multiplier 1/1.15/1.25, schedule .95/1/1.20. Add 30 for training or 50 for specialist recruitment. Duration is 4/6/8/12 quarters by scale, plus two phased or minus one accelerated. Public share 100/0/50% by ownership before explicit subsidies. Example medium mixed licensed plant with training on standard schedule costs 490, of which 245 public. An unconfirmed private partner blocks signing. Debt changes funding and future service, never total project cost. Record versioned terms, domestic shares, foreign liabilities, maintenance and ownership of dividends.

Treaties contain duration, tariffs, quotas, investment, licenses, jobs, exclusivity, dispute venue, withdrawal and ratification. Each clause has a partner value, domestic burden and red line. A hard veto produces a specific alternative or rejection even if the §12 score is high. For a Sela winter reservation, 60 units require releasing 10 to Sela in winter or paying a 25 premium. For Oris, unpublished terms suspend credit. A counteroffer preserves agreed clauses. Apply accepted terms only after required votes.

### Stories and consequences

Each scheduled, conditional, probabilistic, character, foreign or consequence-driven event records cause IDs, witness IDs, proposal sponsor, opposition, promises, affected groups and follow-up. A steel mill authorized in 2027 may encounter imported cost increases, later employ Sami, gain a competing foreign supplier and become an election issue. Trigger each step from actual construction, jobs and price history. A canceled mill instead leaves a vacant site and a different conversation. Historical text references what happened.

For every reported change, keep opening value, ordered deltas, units, calculation order and final value. Book interactions and rounding separately. A −4.8% manufacturing change could contain −2.1 power, −1.4 import cost, −1.9 demand and +0.6 support in percentage points. Explain the attribution method, redact unknown causes into an unexplained remainder and preserve source links. Present through morning correspondence, parliamentary records, newspapers, treaty folders, private letters and the royal diary.

## 30 · Royal outcomes and development plan

Royal removal requires a final constitutional judgment for a specified grave breach, a public response hearing, then 140 seats for deposition. A replacement claimant needs a lawful succession determination. Abolition requires a convention, 140 seats and a referendum under §20 explicitly ending the monarchy. A sovereign debt administrator can replace a cabinet without ending a reign. Apply the mandatory order in §22. Death when enabled takes precedence over voluntary abdication. A military ultimatum that replaces only the ministry leaves a constrained reign and opens a restoration hearing. Record a coup ending only when it removes the king or permanently strips the Crown of all independent authority.

Additional optional legacy chapters unlock once per reign. Combine chapters when appropriate. Every chapter allows continuation. Compare real values to opening data, use sustained evidence and retain the full historical record.

|Chapter|Evidence at close|
|---|---|
|Industrial transformation|Real manufacturing value added ≥1.75 times opening and diversified sales to three partners for eight quarters.|
|Regional influence|Three active multilateral agreements initiated by Varenna and two completed mediation mandates.|
|Prosperity|Real income per capita ≥1.5 times opening and no arrears for 12 quarters.|
|Shared prosperity|Inequality index ≤32 and low-income real income up 30% for eight quarters.|
|Energy independence|Domestic supply covers demand without rationing for eight quarters.|
|Peaceful reunification|A documented former division resolved by mutually ratified settlement and local consent. Suppress if no qualifying division exists.|
|Technological leadership|Research ≥80 and real technology exports doubled for eight quarters.|
|Silver jubilee|100 completed quarters. Revisit Ren's recollection and the chair.|
|The constitutional king|Two peaceful changes of governing party, both accepted by the king, with independent courts ≥75.|
|A settled succession|A prepared successor, uncontested legal record and voluntary transfer. Add to the abdication epilogue.|

### Production tools and tests

Add domain modules Biography, RoyalHouse, Authority, Succession, MonthlyClock, AccountingJournal, Banking, InputOutput, PolicyBuilder and CausalHistory. Store king_id separately from pm_id, government_id, heir_id and party leader IDs. Use a realm-wide public projection and private correspondence keyed by witness. A signed decision stores legal authority version, required countersignatures and terms. Track royal and ministerial approval separately through every view, save, test and historical report.

Build a separate Godot authoring tool using the same registry and validator. Edit world graph, portraits, actors, sectors, firms, treaties, policy parameters, question branches, events, dialogue and endings. Preview as a selected viewer and date, follow references and show effects before and after. Detect duplicate IDs, invalid units, impossible conditions, missing successors, stale speakers, cyclic triggers, unreachable endings, contradictory biography text and incomplete translations. Save validated JSON to a staging pack and run headless fixtures before publishing a version. Optional Python utilities support offline balancing. No runtime dependency.

|Milestone|Deliverable and gate|
|---|---|
|M0|Internal content editor, journal inspector, definitions, validator, chronology, question graph, royal powers and opening fixtures. Test every answer and all skips.|
|M1|Kitchen scene, one ministerial disagreement, first letter and decision register. Monthly clock, transaction ledger, first playable royal desk, order preview, receipts, save and restore. Reconcile §18.|
|M2|Sector and stock flows, banking and household balances. Verify no duplicate debt service or inputs.|
|M3|Policy builder, triggers, consequence history and six playable quarters. Test disputed contracts and deadline pauses.|
|M4|Civic factions, confidence, royal assent, committee votes, first election and cohabitation.|
|M5|Complete household, heir, Ren, succession, personality drift and private letters.|
|M6|36-province graph, routing, map overlays and roll-up comparison to twelve districts.|
|M7|Treaty workbench, autonomous world and expansion packs for the remaining governments.|
|M8|Defense, logistics, war settlements, civilian recovery and reconstruction.|
|M9|Complete narrative production, era variants, character replacements and first-term playtest.|
|M10|Every royal ending, continuation and legacy, with trigger and prevention fixtures.|
|M11|Release editor and content pack workflow after internal use from M0.|
|M12|Long campaigns, accessibility, balance and clean offline build.|

Automate passive, industrial, fiscal, welfare, centralizing, diplomatic, isolationist and random legal play. Run the §27 seed suite per style and compare government turnover separately from royal survival. Log growth, inflation, debt, defaults, unused orders, conflict, coups, repeated paragraphs, queue size and turn latency. A simulation passing accounting tests still requires human playtesting.

**Royal regression suite.** Run a rejected budget, a confidence loss, a party split, an opposition victory and a replacement cabinet. All must preserve the king ID and household. Test one royal return and mandatory second assent. Reject a royal demand for unappropriated public money. Test minor regency, renunciation, no eligible heir, contested deposition and a change of PM during a paused month. Save just before a royal hearing and replay without duplicating votes or household benefits. Verify the §3 worked profile, opposite answers with identical childhood, skipped memories, a corrected Q4, a private conversation inaccessible to journalists, and a personality change supported by two annual reviews.

**Handoff.** Use the release plan in E–H. M0 and M1 have partial prototype coverage. Preserve actual schema-1 king saves through migration tests.

**Remaining production work.** This specification defines the design, sample content and acceptance criteria. Author the full set of world records, district polygons, calibration inputs, dialogue variants, era-specific scenes, art and test fixtures during development. No executable or completed balance pass is included.


## 31 · Decision register, information and history

The player should be able to answer five questions about any signed act years later. What did I know? What did I authorize? Who changed the terms? What was delivered? Who experienced the result?

### Six layers and mutation boundaries

|Layer|Owns|Restriction|
|---|---|---|
|Presentation|Godot scenes, map, diary, negotiations, royal agenda|Read projections and submit intents only.|
|Application|Commands, queries, previews, validation, viewer permissions|One route shared by every UI and automated player.|
|Simulation|Monthly scheduler, domain services and event reducer|Consume immutable inputs, emit typed facts and postings.|
|Rules and content|Compiled Charter, policies, dialogue, formulas, packs|Data-only grammar, versioned definitions and deterministic ordering.|
|Campaign state|Aggregates, temporal relationships, knowledge, journal indexes|One writer per field. No scene references.|
|Persistence|Snapshots, migrations, append-only journal and annual archive|Commit whole revisions, retain prior verified generation.|

A command is a request. An event records a completed fact. A projection is a disposable view rebuilt from facts. Views cannot authorize actions by enabling buttons. Commands use the same validation at preview and commit.

```json
{
  "command_id": "king-1-004",
  "campaign_id": "narrows-demo",
  "branch_id": "main",
  "expected_revision": 12,
  "actor_id": "king.sam",
  "decision_id": "grid-venn-001",
  "proposal_version": 2,
  "definition_id": "order.i01",
  "definition_version": 1,
  "action": "authorize",
  "target": "province.02",
  "month": 1,
  "terms": {"ceiling_thousands": 600000, "deposit_thousands": 150000},
  "basis": ["charter.63.v1", "law.grid_appropriation"],
  "depends_on": ["permit-venn", "minister-signature-17"],
  "report_ids": ["ward-001-v1"],
  "promise_ids": ["promise.green_grid"]
}
```

### State machine and immutable evidence

1. Create a case for a public issue. It may contain competing proposals, private meetings, amendments, a court case and replacement programmes. Separate IDs for case, decision, version, command, event, installment, obligation and report. Display I01 alongside the title. Never use the display code as a primary key.
2. Draft → proposed → under review → amended or authorized. An amendment creates a new immutable version with a change summary and parent. Invalidate affected signatures and recheck affordability. Mark old versions superseded. Keep failed and withdrawn proposals discoverable.
3. Authorized → funded → in progress → delivered → independently verified → closed. A stay, shortage or funding gap creates a dated hold with reason and resume condition. Cancellation, expiry and rejection each get their own terminal entry. A closed decision can still have active warranties and downstream effects. A correction appends a new fact. Never edit history in place.
4. For every effect record root case, parent event IDs, month, phase, sequence, responsible actor, witnesses, dimension, before, delta, after, units, source definition, scenario version, visibility and certainty. Cause links point only to earlier sequences. Store delayed effects with due time, recheck condition, source and unique occurrence key. Rescheduling supersedes the old occurrence. No orphaned timers.
5. A promise has promisor, beneficiary, exact words, measurable test, due month, grace period if signed, evidence required and consequence. Track offered, accepted, partial, fulfilled, breached, renegotiated, waived. A renegotiation needs beneficiary consent. Close obligations once by unique ID and beneficiary. A missed pledge and a late repair remain separate historical events.

**Venn worked trail.** In January the king pledges sponsorship, Tal sponsors, the Assembly's existing appropriation is checked and Energy signs. Record deposit 150 and remaining commitment 450. Signing fulfills the Greens' contract condition. No power increase occurs. April delivery earns 150. A July route closure delays the second work unit and its payment. The October shipment restores work, then January 2028 completes the third unit. Total 600. With testing passed at the t5 close, benefits begin t6, April 2028. The originally scheduled t5 opening is preserved for comparison. A public statement promising uninterrupted service has a separate verification test using observed service. Leda can praise a working ward and still criticize the delay.

If canceled after the first delivery, paid 300, unperformed 300, fee 30, final cash cost 330, released commitments 270. Preserve acquired equipment, close open work, invalidate future commissioning and notify those relying on the project. The signed-contract pledge stays historically fulfilled. A new political dispute can arise over cancellation.

**Player views.** Pin cases on the desk. List awaiting signature, awaiting others, at risk, overdue, disputed and completed. Filter by province, ministry, reign, recipient, money, party and promise. Show original and current terms side by side, then a dated timeline, beneficiaries, spending, enforcement and actual outcomes next to the original forecast interval. Provide “As known then” and “What we know now”. The historical version uses only information available to that viewer at that time. Never label an association a proven cause. A hidden component appears as an unexplained remainder.

### Uncertainty and world history

A statistical observation records subject period, measurement method, publication date, revision, estimate, interval, coverage and source. For example the private underlying employment model implies 15.3% unemployment. A preliminary survey puts it at 14.7% with a 14–16% range. A subsequent release can revise it. Sample measurement noise once per survey, persist it and reduce the range with coverage or audit. Never roll noise on display. Exact cash and legal votes remain exact. Private letters, ministry files and published statistics have separate readers. Ministers forecast from the evidence they possess. Distinguish observation revisions from later real changes.

At each annual review derive world conditions from the prior four quarters. Expansion requires weighted world growth above 3% for two years. Financial stress requires at least two significant partners with impaired loans above 12%. Trade fragmentation requires restricted routes above 20% of pre-shock world trade for four quarters. Energy transition requires low-carbon capacity additions exceeding fossil additions for three years. Aging requires rising dependency for five years. Technological diffusion requires adoption in three powers. Regional unrest follows concurrent verified crises in two neighbors. Leadership shifts when an industrial challenger leads output and trade for five years. When a pack lacks required data, disable the corresponding test with an editor warning.

Each active condition offers dated opportunities and constraints to exposed actors, including expansion orders, refinancing scarcity, rerouting, equipment licenses, care demand, relocation bids or mediation. Compute one exposure-weighted external shock per affected market. Actors can benefit from diversion. Never apply a second generic national penalty. Require two annual reviews below threshold to exit, then two years before repeat entry. Archive the cause, affected places and competing newspaper interpretations.

### Reliable simulation and inspection

Deduplicate by campaign, branch and command ID. An exact retry returns the prior receipt. A different payload under that ID fails. Check expected revision before accepting a new command. Sort same-stage conflicts by legal priority, due date and stable ID. Only explicit player priorities resolve discretionary resource conflicts. Preserve signed clauses, snapshot the consent rule and recheck continuing legal authority. Emit no event for a failed preview.

Each committed batch stores first and last sequence, parent revision, schema, compiled rules version, command payloads, recorded random results, applied facts, postings and closing state digest. Keep startup and annual snapshots plus rotating quarter autosaves. Load the newest valid snapshot and apply subsequent committed facts once, without running rules again. Independently resimulate commands in the pinned build for diagnostics. Compare canonical state after each stage and report the first differing entity, field and input. Fork an earlier save into a new branch with an immutable parent pointer. Never mix branches in ordinary histories.

Write data files before their commit manifest. Discard incomplete tails after interruption. Keep a durable pending-month checkpoint for player interrupts. Test interruption after reservation, countersignature, bank settlement, event scheduling, history flush and manifest replacement. A recovered world must equal either the old or the new complete revision. Persist localization key, arguments and accepted text for binding speech. Do not change the effect of a historical order when a localization pack changes.

**Developer workspace.** Ship an internal read-only state browser, character edge inspector, vote preview, transaction reconciliation, input-output trace, event eligibility tree, month stepper, history comparison, pack validator, geographic editor and automated runner. Editing simulation values forks a visibly marked test campaign. Exclude private-state tools from the player interface. Start the authoring tools with the first content pack. Release the public editor only after round-trip validation.

## 32 · Additional acceptance checks

|Test|Pass condition|
|---|---|
|Biography and privacy|Full and short routes, child-free king, both children, no partner, widower and skipped answers yield valid scenes. A portrait cannot change the succession register.|
|Relationships|Ren's two vector updates reconcile. An unwitnessed act reaches no other character. Repeated hearing, retelling and reload do not duplicate rewards.|
|Authority|A high control reading without delegation fails full authority. A dissolved cabinet cannot sign. A successor ministry inherits valid commitments.|
|Calendar|A seventh major engagement requires replacement or delegation. A month-three loan cannot settle a month-one invoice retroactively.|
|Economy|Both GDP audits equal 20500. A 10% energy shock gives basket 101.2. The steel constraint delivers 80. Equity, cash and inventories reconcile after partial repayment, provisioning and rescue.|
|Decisions|Test amended terms after signature, duplicate submit, blocked approval, delay and cancellation branches. The Venn promise and hospital outcome stay distinct.|
|History|Earlier viewer sees the 14.7% survey, later viewer sees revisions. Verify protected sources stay private after succession.|
|Performance|Record median and 95th percentile turn time, memory, archive size and replay duration on named hardware at turns 1, 100, 400 and 1000. Profile before changing languages.|
