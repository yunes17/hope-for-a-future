# Live schema (1)

Content source: content/kingdom.json. q maps stable prompt IDs to [prompt, ordered answers]. Answer index -1 means withheld. orders maps 14 stable codes to [title, cost in millions, staff, timing, explanation]. cab contains six advisory rows. tests/fixtures/legacy_content.json freezes the exact source and answer order for migration.

Campaign state contains version (1), king, answers, plan, consent, closed, journal, months, cash, debt, capital, legitimacy, union, equipment, maintenance, commitments. Optional contractor_trust and energy_trust are added by qualifying orders. Amounts in the state and monthly rows are integer thousands of crowns. Each month row is [opening cash, receipts, operations, interest, immediate spending, issuance, closing cash]. The journal has [order_code, receipt_text] entries. Commitments are text reminders and are not posted automatically. The current prototype's "closed" is a one-quarter completion flag.

## Proposed schema 2 (not implemented)

Use stable campaign ID, version, content version, absolute month, phase, revision, current plan and its signatures, active obligations, completed orders, monthly postings, immutable receipt IDs, pending choice, biography facts and eventually RNG stream records. Assign unique record IDs using campaign/decision/occurrence. Keep historical terms and posting keys independent of human-readable labels.
