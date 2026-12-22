# Economic implementation notes

Use [the common manual](../../GAME_RULES_AND_ENGINE.md) for the complete rules and [the persistence guide](SAVE_SYSTEM.md) for compatibility.

The accounting unit is one thousand crowns. The UI divides by 1,000 for millions. Rates and index changes use basis points. Employment is stored in persons. The new engine is a deterministic 2050 scenario calibration with a twelve-month horizon. All parameters describe fictional Varenna.

For 030, sim/living.gd supplies summer route coverage on a temporary plan for the Mera agreement. For 029, sim/development.gd extends the frozen 023 engine. Read manual section 8 for the monthly scaling, restore step and project effects. GetVar also exposes Knowledge, Engineering and Logistics.

## How to read a quarter

The Crown session owns the campaign dictionary. Its economy field is econ. Economy is a scene-independent RefCounted class. The forecast constructs an isolated plan, applies tax and energy policy, schedules all active commitments and considers the September maturity. Enactment rechecks the plan. The Ink bridge exposes integer inflation, unemployment, food, housing, real_pay, confidence and rate values via GetVar. Ink cannot write the financial ledger.

Monthly ordinary cash uses equal integer installments with the residual posted in month three. Each signed project fee, issue and redemption posts once at the end of its quarter. The two urgent audiences can change available power. A shortage is unmet demand after reserves, so using the last available reserve unit does not itself cause a blackout. The nine sectors in content/sectors.json are keyed by name. Columns are annual opening value added, jobs in thousands, import dependency, electricity dependency, export weight and representative district.

Production uses the lower of demand and available capacity after input and power constraints. Essential services receive priority. Quarterly sector value added is the mean of three monthly production run rates. Jobs move 35 percent toward productivity-adjusted requirements. Demand responds to prior confidence and interest, construction work, water investment, relief and the business surcharge. A grid installation increases supply in subsequent quarters. The commercial power mix starts at 40 domestic and 60 imported units. The quarter after signature replaces ten imported units, before the second payment is posted. The import bill includes those costs once. The strategic 0–8 emergency reserve uses separate units.

Food, housing, power, transport and other prices have weights 28, 24, 12, 12 and 24 percent. Inflation compares to the same month one year earlier using a 12.6 percent opening backcast. Real wages use current CPI. Debt service and credits affect disposable income. A separate low-income basket puts more weight on essentials. Confidence below 45 costs one deputy at close and confidence of at least 50 wins one. Monetary policy adjusts by at most one percentage point at a quarter boundary. The new policy rate applies prospectively.

Tax bases for the next session respond to employment and pay, confidence, nominal output, imports, currency conversion and energy output. Benefits rise by 25M per extra unemployment point above 14.2 percent. The opening quarterly budget has 5,000M receipts and 4,600M operations. Interest on 40,680M domestic and 20,000M external principal is 810.2M. A 2,800M opening treasury therefore forecasts 2,389.8M before discretionary measures. Borrowing never enters tax receipts. A 1,200M issue locks the prevailing policy rate plus spread, first paid next quarter. The original Bond proposal retains its separate 15M quarterly cost and prevents September redemption. The central bank absorbs half the external balance subject to reserves. FX changes revalue foreign principal, without changing Treasury cash directly. Cash close equals opening cash plus fiscal balance plus issues less principal. The four-quarter nominal GDP denominator rolls forward and excludes financing.

## Saves and verification

Calibration 023 is the model in sim/economy.gd with sectors, industries and council tables under content/. Before changing a released coefficient, copy the current implementation and tables to a new immutable archive, dispatch prior calibrations to them and add a new version ID for new games. The loader rejects unknown versions. Saves with econ but no calibration predate this protocol and use 022. They replay and continue with sim/economy022.gd and content/v022, including the original twelve decisions. Saves without econ retain their old financial records. A mid-quarter import completes the outstanding quarter at its original terms. All new entries and balances are checked on restore.

For 023 the nine sectors allocate output and jobs across nineteen industries by the opening weights in industries.json, using largest remainders. Ice works, training, clinics, guesthouses and freight affect the corresponding industries while active. Machine tools raise productive output after installation. Parent production incorporates increments once before employment, taxes and trade. The register reconciles to each parent, never adding children to parent GDP. These are industrial estimates using parent constraints. They are not nineteen independent firm simulations.

Tests in tests/economy.gd exercise 32 combinations, pure previews, the 101.2 basket fixture, forecasts, taxes, power priority, expiration, financing, September and corrupt reports. Run tools/test.sh or tools/test.ps1 from the project. Full campaign and migration suites are also required.

## Limits

This is the compact nine-sector model. Representative district outputs are industry proxies. They are not census estimates. The model uses aggregate price proxies and checks sector sums, fiscal flows and debt. It does not yet have independent transaction-level income and expenditure GDP audits, a firm or banking ledger, complete inventory chains, household microdata, bond auctions, multi-year rollover or creditor-specific restructuring. Mandatory reserve breaches still use the 2050 political penalty. Those extensions are outside the current product scope.
