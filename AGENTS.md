# Working on Hope for a Future

## Start here
1. Read docs/development/CURRENT_STATE.md, docs/architecture/CRISIS.md and docs/architecture/ECONOMY.md first. Older 2027 plans apply only to legacy work.
2. See docs/architecture/ENGINE.md only for historical 2027 internals. Keep released calibration versions immutable.
3. Consult docs/vision/NARROWS_MASTER_V4.md for the authoritative creative design. Its original release timeline and implementation snapshot are historical. The development backlog tracks actual progress.
4. Inspect the live repository and run tools/test.sh (or tools/test.ps1 on Windows) before modifying a completed system.

## Campaign direction
- Read docs/architecture/CABINET.md for private conversations. Keep the recorded history authoritative and enforce deadlines. Use distinct names for panel variables in court.gd because it inherits main.gd. Keep the strict warning settings enabled.
- Read docs/architecture/BRIEFING.md. Keep separate decree and Assembly portfolios. Introduce a problem before asking for a decision. Distinguish confidence from support for a bill. District reports must reconcile to the current ledger.
- Read docs/architecture/STATE_COUNCIL.md before changing politics. Keep the rival state, negotiated peace, war victory and defeat, economic collapse, civil war and economic powerhouse as major campaign paths. Preserve parallel consequences for government and family. Require a credible chain of events and actionable warnings before severe outcomes.
- Preserve political alternatives to war, independent parliamentary approval for new spending and the existing family rules. Treat the December review as the boundary of the prototype. The long-term vision remains open-ended.

## Product constraints
- Keep the economy at medium depth. Each policy needs a traceable trigger, timing, cost and result, with matching forecast, actual ledger and save replay. Prefer fixing missing links over adding sectors or coefficients.
- Family members remain loyal, even at minimum trust. Write disagreements, personal boundaries and reconciliation. Never use relatives as conspirators or have them betray one another.
- Give promises a human context. A legitimate emergency warrants help and rescheduling. Only deliberate neglect with an informed choice can justify resentment. Never force a choice between saving lives and a routine family event.
- Reveal conditional proposals only when their facts exist. Distinguish authorisation from completed work. Use the same gate for map, council, dossier and enactment. Visible measures should explain temporary money, votes or authority constraints.
- Original fictional contemporary Kingdom of Varenna. The player is the king of a unitary parliamentary semi-constitutional monarchy. Parliament and cabinet retain lawful independent powers.
- Godot 4.8 standard, GDScript, native offline single player. Prewritten options and authored branching dialogue; no runtime LLM.
- Keep the existing navy/brass palace style until visual improvements are needed for usability. The player liked the visuals but found the prologue a questionnaire, decisions insufficiently informed and Q1 too short. Build for those experiences, and preserve the open-ended vision.
- Immediate shipping target is a convincing first year (2050), developed in small playable increments. Do not implement distant-country geography or a full banking model before the core clock and recurring obligations work.

## Engineering
- Domain logic must remain independent of the scene tree. A reviewer should be able to run the simulation without opening a single scene. UI reads projections and submits commands; never move authoritative money or apply a consequence in a button callback.
- All money is integer thousands of crowns. Keep periods, amounts and IDs explicit. Preserve order/biography identity across versions and freeze the schema-1 mapping. A signed obligation or historical receipt must not be silently changed.
- Preview and candidate calculation are side-effect-free. Invalid/repeated commands must not advance time or post a transaction. Validate data and handle failed saves without replacing the active world.
- No new dependencies or schema changes without a clear need, tests, and a documented migration. Never discard a legitimate player save to resolve an error.
- New implementation should use typed GDScript. Reuse existing modules until a demonstrated need warrants change. Avoid speculative scaffolding.

## Tests and delivery
- Keep the v0.1.0 baseline fixture immutable. If intended gameplay changes a reference result, retain the old test under legacy mode and add explicit new expectations.
- Run both the independent foundation suite and UI smoke suite. A new mechanic needs positive, blocked and interrupted/resumed cases where applicable. No test claimed passed if not run.
- Use Git branches for discrete increments. Keep main releasable. Record change, test evidence, version, save compatibility and next task in CHANGELOG.md and docs/development/. Keep the source and private saves separate; do not add a remote or publish without the owner's authorization.
