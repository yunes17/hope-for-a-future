> Historical 2027 material. For the current 2050 game see CURRENT_STATE.md and ../architecture/CRISIS.md.

# Next: 0.1.2 — calendar and second quarter

Start here. Keep 0.1.1.1 runnable; preserve original v0.1.1 and v0.1.0 tags. Preserve optional completed prologue route and its original answer mappings in migration. The initial goal is a coherent April through June with the same reign, not a displayed date change.

1. **Time model.** Add an absolute month, phase, revision, next operation and historical quarter key. Unit test date 1/3/4/12/13. Keep input/preview pure.
2. **Migration.** Use actual schema-1 inputs/outputs in tests/fixtures. Preserve January drafts and their accepted concessions. A closed save becomes April planning with the original Q1 months and receipts. New saves must have a schema marker and a separate path; never overwrite the old slot.
3. **Monthly scheduling.** Confirm once, advance one real month with an immutable posting key, persist checkpoint, resume exactly once. Opening a screen or canceled review never advances time. Paused May should reload at May.
4. **Minimum carried effects.** For the vertical slice, add actual dated 150M Venn invoice when its verified work is delivered, 16.8M quarterly E01 coupon and E02 40M quarterly payroll relief where signed. No duplicate opening deposit. Record other signed future terms as structured pending records even if not yet due. On a missing required delivery/authority defer with a reason rather than invent capacity. Provide a lawful no-new-order path when funding is tight; implement the remaining debt and arrears options in 0.1.3.
5. **UI as a projection.** Display January/April and other dates from the active state. Archive completed Q1 orders. Do not reopen completed one-off proposals. Provide an April brief, a meaningful follow-up and a next-month action. Keep the palace art.
6. **Independent fixtures.** For an unchanged flow and one April invoice, March balance 2079.8M → June 1519.6M. Without delivery June 1669.6M and one installment remains pending. Financed I01+E01+P01 March 2799.8M → June 2222.8M with invoice and coupon. L01+E02+P01 March 2334.8M → June 1964.6M with clinic-safe payroll relief. A save/reload mid-quarter must match an uninterrupted run. Prevent duplicate payments and no-action month skips. Do not label a compact scenario as a fully dynamic economy.

This scope corresponds to the earliest B01–B03 work in the original V4 plan; B01 is complete here. 0.1.3 will deepen the obligations model and stress tests through September, t13 and refinancing. See V4 E for additional expectations.

Definition of done: an actual second quarter, correct receipts and save migration, regression tests, docs and owner-playable build. If the player cannot tell what was delivered and what remains owed, fix that before adding more actions.
