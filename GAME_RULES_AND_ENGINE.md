# Hope for a Future · Game rules and engine

**Playable release 0.3.6 · 2050 campaign · Godot 4.8 standard · economic calibration 032.** This manual contains spoilers. A player can stop after section 2. A writer should also read 3–6 and 10. A simulation developer should read 7–12. For assignments and test commands see [AGENTS.md](AGENTS.md).

1. [The role and the calendar](#1-the-role-and-the-calendar)
2. [How to read a decision](#2-how-to-read-a-decision)
3. [Opening memories and family](#3-opening-memories-and-family)
4. [Council, Assembly and personal influence](#4-council-assembly-and-personal-influence)
5. [Year of decisions](#5-year-of-decisions)
6. [Foreign affairs and final outcomes](#6-foreign-affairs-and-final-outcomes)
7. [Energy, forecasts and the ledger](#7-energy-forecasts-and-the-ledger)
8. [Production, households, trade and credit](#8-production-households-trade-and-credit)
9. [Policy effects, gates and live tables](#9-policy-effects-gates-and-live-tables)
10. [State, narrative and command flow](#10-state-narrative-and-command-flow)
11. [Save compatibility and replay](#11-save-compatibility-and-replay)
12. [Worked checks and boundaries](#12-worked-checks-and-boundaries)

## 1. The role and the calendar

You are the new king of Varenna, a unitary parliamentary semi-constitutional monarchy on the Gulf of Aven. Queen Mara, your mother, has died. Iven Tal remains prime minister. You can order the royal household, engineers, ports and emergency stores within existing appropriations. New expenditures outside these powers, taxation and borrowing require the Assembly. The king cannot unilaterally give Tal confidence. The Assembly cannot spend the same money twice.

The prototype is a single year with no rolling campaign after the December review. Time moves when a session closes. Reading files, touring districts and holding private audiences do not spend a quarter. Entering a conversation can lead to binding choices. Optional opportunities lapse with the season.

| Planning session | What happens when you close | Next playable scene |
|---|---|---|
| January · Q1 | January posts, a checkpoint is written, February heating call interrupts, then February and March post | April freight hearing |
| April · Q2 | April to June post. The yard pledge and port ambition are assessed | July relief allocation |
| July · Q3 | Survey default if necessary, July posts, checkpoint, August harbour call, August and September post including the note maturity | October household accounts |
| October · Q4 | October to December post, including winter supply and outstanding instalments | December review, internal turn 5 |

A hearing at the start of a season follows settlement of the previous one. It cannot rewrite that quarter. December is a review state, never a fifth budget period.

## 2. How to read a decision

- **Kingdom** opens four reports. Daran covers Aster, Daran, Keld and Tor. Venn covers Venn, Senna, Rusk and Lume. Cavo includes Cavo and Isel. Lyr includes Lyr and Marel. A check mark means at least one measure was enacted there. It does not certify completed work.
- **Briefing** gives the expected vote count, household confidence, current shortages, foreign messages and risks. A projection uses orders signed so far. Unchosen future emergency draws are excluded.
- **Council** offers conversations and cabinet profiles. Choose **Royal decrees** or **Assembly**, then a subject and a file. The same institutions can be filtered by district. Consequences of waiting, advice and terms precede the binding seal or vote. Reducing authority or changing support happens at enactment. Money is posted on the schedule below.
- **Treasury** distinguishes cash, borrowing, fiscal balance, commitments, employment and industry output. **Gazette** keeps public news, the diary and political observations. **Codex** explains names and institutions. **Review quarter** previews the close. **Save** records the current board state. The automatic checkpoint is independent.

If a file is missing, check its season, prerequisite, prior decision, completion date and district. A revealed but unavailable file should explain the specific missing votes, authority or finance. Signed files remain accessible as records. A decision cannot be signed again. Read a hearing’s terms before using it. The hearing itself is a commitment.

**Example.** A hospital can have diesel for winter, lose heat in February and still need a permanent substation. The first decision protects January patients. The second concerns heating. The third is an infrastructure project requiring delivery, funding and two settlement dates. They solve different problems.

### Card layout and responsibility in 0.3.6

The map is a geographic index. Arrow buttons change district focus. Its profile shows population, employment, output and local news. Invitations live in Council. Briefing displays Parliament, Households, Power, Foreign affairs, Defence or Treasury. A fleet mandate or ceasefire opens Foreign affairs. Otherwise a projected cash shortfall opens Treasury and Parliament is the default. No display change advances time. The Treasury presents signed cash flows with separate monthly balances. A royal order must go through review, then the seal. Leaving the signing card spends nothing. Assembly votes and direct choices inside Ink follow their own rules.

### Reading the atlas and the year

The atlas is drawn in a space of 832 × 520. The four district names and their eight localities open the corresponding district report. Venn uses backup power at first. Fuel covers winter, while Port releases the transformer from Cavo. Grid funds the work. The windows light in the first operating quarter after funding. The second payment still falls due that quarter. Expansion waits until both settlement dates pass. Ships show the status of the dispute, including patrols under Passage and a ceasefire under truce. They do not measure fleet strength.

The top figures are authority, energy, government confidence against the 106 threshold and cash in millions. Parentheses show the most recent change seen on returning to government business. Loading resets the comparison. Individual bill votes remain in the proposal. In government, the book, disk and three lines open the Codex, save the reign and open the menu confirmation.

After each quarter a dated note reflects Fuel, Port, the August response or the October audit. The next season’s scene has already been prepared. Continuing or reading the monthly reports posts nothing. An audience checkpoint returns to the conversation. A signed royal document applies once before the wax animation. The immediate fuel order during Tal’s call remains a direct Ink choice.

### The Crown estate in 0.3.6

Kes has two separate sites. The army can repair the north runway. The south workshop is leased until December. January’s choice between a trainee promise and a published bid shifts Inland or Chamber by one. In April the public appeal route adds two independent votes to Appeal. Private review changes Sera’s account without enacting the bill. July’s piano choice returns in correspondence. October inspection makes the two competing leases available under Government. Leaving both unsigned keeps a rolling licence. The commercial offer advances 120M once in the asset ledger. The cooperative requires 25M. A previous promise or published tender changes scrutiny next year.

| Commitment | Payment in millions | When and where it matters |
|---|---|---|
| Solar roofs | 55 twice | After two quarters, imports fall by eight commercial units. Each unit costs 10M per quarter. The 80M reduction affects trade, never a direct Treasury receipt. |
| Ground loops | 70 twice | After two quarters, December demand falls by one emergency unit. |
| Battery banks | 65 once | Add two reserve units once at settlement, capped at eight. Separate from the mobile harbour battery. |
| North runway | 60 twice, start in January | Combine with trained radar controllers to fly an August delivery. |
| Radar | 45 once | Available one quarter later. A flight substitutes for a sea delivery, never a second point. |
| Territorial engineers | 35 once | From the following quarter, can move August passengers without moving cargo. |
| Licence review | 15 each quarter through December | A separate Assembly programme. Sera’s licence is corrected if approved before October. |

The political reserve target of 1,500M is included in Treasury cash. Forecast fees include outstanding instalments and travel grants. September principal is separate. Committed payments lists these future outflows by quarter. On a fresh desk the no-order forecast is 2,389.8M. Fuel costs 40M and changes it to 2,349.8M. The opening 2,800M also funds the ordinary deficit. Cash displays round to tenths of a million. Settlement and replay use integer thousands.

The new cabinet has nine profiles. The original four private visits still have their own eligibility windows. Five additional portfolios use memories and policy arguments. A cabinet opinion is narrative unless a specific vote or response rule is documented. The closing discussion with Tal distinguishes an outgoing ministry from a surviving government. A coup, civil war or crash skips ordinary agenda setting. The horizon screen derives consequences from existing flags without paying or renewing any contract.

## 3. Opening memories and family

There is no chosen personality class. A recording, a kitchen conversation with your sister Elin, a visit by Leda from Venn hospital and a freight slip establish the monarch’s history. A proclamation lets the player enter up to 40 characters. The name is trimmed, with Sam as the blank fallback. The three independent memory choices give 27 combinations before other decisions.

| Memory | Alternatives and initial effects |
|---|---|
| Work | Engineer +2 Energy and circuit question. Depot dispatcher +1 Authority and freight question. Cooperative bookkeeper +1 Chamber and payment question. |
| Elin | Spare key +2 Elin. Estrangement −1. Sharing care of Dad +1. Each has a later callback. |
| Motive | Listen +1 Inland and a deputy for answering in February. Command +1 Authority and another before June refresh if Port passed. Family first +1 Elin and a Wednesday promise. |

Playing the recording again records a memory. At the gate a shared entrance gives River +2, Elin +2, Tomas −1. Separate services give Lantern +2, Tomas +2, Elin −1. Giving Elin the original slip gives her +2 and Tomas −2. Keeping the inquiry private gives Tomas +2 and Elin −2. Her photograph survives. Neither choice alone supplies the public evidence gate.

Familial loyalty is invariant. Trust affects wording, access and willingness to testify. Tomas can oppose an audit and still protect the vote. Elin helps during an emergency even after estrangement. A valid interruption reschedules breakfast. No choice pits a normal family promise against rescuing patients.

## 4. Council, Assembly and personal influence

**Three kinds of state.** Boolean flags remember events. Integer opinions range from −10 to +10 for River, Lantern, Tomas, Elin, Coast, Inland and Chamber. Resource pools start at 4/8 emergency Energy, 8/8 Authority and 2,800M cash before memories. New reigns refill to the full cap each quarter. Depot work and the command motive each add one to the cap. Command with a Port release by June adds one more from July. The maximum is eleven. Calibration 030 restores three or four. Earlier imports restore two. A fresh bill hearing and a new minister invitation are available each quarter subject to eligibility. Unused meetings do not accumulate. Cash, relationships and emergency stock carry forward. Cash can fall below the reserve. Signed IDs also store their enactment quarter.

**Confidence.** There are 210 seats, 112 coalition members and an opening whip’s count of 109. A majority is 106. The active calculation is

    gap(a,b) = abs(a − b)
    deduction = clamp(ceil((gap − 2) / 2), 0, 3)
    confidence votes = 109 + Chamber − territorial deduction − faith deduction

Use Coast versus Inland and River versus Lantern. Differences of 0–2, 3–4, 5–6 and 7+ cost 0, 1, 2 and 3 votes respectively. Ordinary family disputes do not subtract votes. The household confidence index is a separate 0–100 economic measure.

**A specific bill.** Add the independent votes in section 9, a minister endorsement if eligible, four recovery votes for an eligible cash improvement, and three votes if a public hearing has been held on that bill. The vote is assessed before the bill’s own consequences. A majority may exceed coalition membership.

- Recovery applies only to Notes, Bond, Tariff and Levy when the current close is below 1,500M and adding the measure strictly improves it. An equal balance can pass the fiscal test without earning recovery votes.
- At 103–105 projected votes, one public hearing per quarter can add three for that file alone. A file receives this at most once. The endorsement lasts if you defer. A hearing never enacts the file, waives a cash rule or improves general confidence.
- At 103 confidence votes, Clinics reaches 106 from its health bloc alone. Tools reaches 105 before a hearing and 108 after it. Royal decrees do not check any vote.

**Private meetings.** One optional audience per quarter. Each closes with one mutually exclusive recorded answer. A missed invitation has no direct penalty. Read cabinet profiles for the personal context. The memory table in section 9 is summed once per qualifying fact. Rima also loses one from July onward when the yard pact existed and Training missed June. Clamp rapport to −3…4. Below zero is guarded, zero or one professional, two or more candid.

| When | Meeting | Result |
|---|---|---|
| Q1 | Elena’s application forms | Anonymous review or recusal. A candid Elena who met the king brings one deputy to Bond and Notes. |
| Q2 | Rima’s green stool | Elected apprentice or joint minutes. A candid Rima who met the king brings one deputy to Training and Clinics. |
| Q3 before the survey audience | Tarin’s radio | A direct crew line and rapport ≥2 unlock fishing passage. The ministry route keeps ordinary choices. |
| Q4 | Tal’s spare plate | Meeting both women privately and attaining rapport ≥2 with each unlocks a joint statement worth +2 Chamber. Tal answering alone or separate statements lead to different letters. |

Read-only profiles never grant a meeting. A deputy recruited for one vote does not revise an earlier receipt. Private memories can alter the end letters even when the same national outcome occurs.

### Royal sponsorship and national laws in 031 and 032

Open Council → Laws of the realm or choose a district’s Laws & orders page. A law applies nationwide. Its district is the place where the case originated. The king spends two authority on sponsorship, or three for ownership. The Assembly requires 106 votes. A failed action spends nothing. The independent bloc contributes two on each law before endorsements. Ordinary bills retain their original rules. Royal decrees still bypass the Assembly.

Each subject has two alternatives. One may pass per quarter. A later vote for the other replaces the operating rule immediately. Each text may pass once during 2050. A replaced law remains in the signed record. Past reactions, completed hearings and fees remain historical facts. Read GetVar("law_Buy") for current policy and GetVar("Buy") for past passage. Section 9 lists one-time implementation fees and immediate reactions.

| Subject | First option | Second option |
|---|---|---|
| Ownership | Sell the public stake in the charging network. Transport +2% | Buy the private stake. Energy +3% |
| Education | Tuition-free technical college. Public services +1% | Paid placements. Manufacturing +1% |
| Migration | Recognise overseas credentials. Technology +4% | Voluntary return grants. Agriculture +2% |
| Security | Civilian protection bars sole military command and adds two votes on choosing escorts in October | Joint dispatch lowers the volunteer threshold by four |
| Liberties | Warrants lower the volunteer threshold by three | Open contracts provide evidence for the manifest audit |

Percentages multiply both sector capacity and demand before development and constraints each month. The base is restored afterward. Employment, trade and taxes flow through settlement. No extra residents are added to the fixed census. Security is settled once the Speaker’s protection hearing is resolved. In 031 the July volunteer threshold starts at 50 and can fall to 43, with both faiths still required.

The network begins half public. A half share is worth 120M. The Treasury posts the change in ownership at quarter close, separately from borrowing, revenue and operating costs. Each transaction costs 10M. Selling first provides 110M net. Buying back the entire network later costs 250M with the fee. Asset transfers affect cash, never debt or ordinary revenue. Preview, winter projection, month-end posting, settlement and replay use the same stake change.

### Calendar and invitations in 031 and 032

Every month leaves a dated note in the Gazette. At the seasonal hearings, Quarter letters opens the last three. December also shows them. The campaign retains four policy sessions and the February and August interruptions. A January cabinet debate can secure one deputy for either ownership bill. A completed campus allows an opening visit for Inland or Chamber support. A peaceful summer agreement permits a summit before the corridor vote, offering one point of diplomatic standing plus coastal support or one parliamentary point. A law passed before October permits an autumn review offering Chamber or Inland support. Each event is optional and distinct from private minister meetings.

### The last bus home

In a calibration 032 campaign, a new optional visit to Venn in April introduces Marek, whose hospital appointment takes an entire working day because of a missed connection. Choose appointment swaps (bus_swap) or local tests (bus_local). Either opens a single October follow-up. A player who did not visit in April gets no reminder or penalty. The return visit describes the selected plan. Publishing anonymised evidence gives Inland +1 and marks bus_evidence. Allowing the trial to run longer gives Chamber +1 and marks bus_trial. Both have December callbacks. These are scheduling changes using existing staff, without new jobs or Treasury postings. Cold storage and permanent infrastructure remain separate decisions.

### Public confidence and personal time since 030

Signing a project applies support immediately, once, after its vote. The dossier previews the actual change after the ±10 cap and the Gazette records the response. For example the foundry and engineering laboratory each earn one Inland point on funding. Their production still waits for delivery. A public reaction never counts as a completed site.

Public satisfaction equals household confidence plus Inland, Coast, River and Lantern, minus both division penalties, bounded to 0–100. This reads the existing state. It never pays a second automatic vote for household confidence. July’s overnight bus network can recruit a volunteer crew at the applicable threshold (normally 50) with both faiths positive. Choosing both routes earns +1 each region and +2 Chamber. Choosing either single route gives +2 locally and −1 to the other region. A player can build trust before opening this optional conversation.

April’s optional conversation with Elin begins when she finds a paper fish in their mother’s gardening shoes. The school or private afternoon choice returns in October. Both add one Elin. The October conversation reflects completed projects or a hospital message. A joint call or written reply adds one Elin and can return in a quiet December. Skipping either is safe. These scenes and the July housing call are independent of the minister slot and never repeat after a decision.

## 5. Year of decisions

### January and February

Tal offers immediate fuel or time to investigate. Deferral keeps the decree available until Q1 closes. Missing Fuel costs two Inland and transfers three patients. The winter map offers the Cavo foreman and Venn nurse once each. Either quay reply records the manifest. Public clarification gives Chamber +1 and Tomas −1. A private check gives Coast +1 and Tomas +1. The ward call gives Coast +1 for a coastal delegation or Inland +1 for sending the account to the Speaker.

The optional committee afternoon chooses open debt books (+2 Chamber), a yard agreement (+3 Chamber conditional on Training by June) or mediation between faiths (+2 to the weaker group, +1 Chamber if tied). The two-minister early ferry audience is available in Q1 or Q2. Students first or publication of travel claims gives Chamber +1 and Tomas −1. Inviting employers or speaking to the union gives Coast +1. In Q3 or Q4 a follow-up can put the photograph in the palace (+1 Elin) or Assembly (+1 Chamber).

The heating call occurs after January. With at least two units you can draw two and gain one Inland. A borrowed generator instead costs one Coast and a sailing. Both heat the ward, honour the listening promise and let the family-first route meet at lunch. A separate blackout can still occur if the remaining reserve fails to meet demand.

### April and June

At the freight hearing, Elin offers testimony at Elin ≥2. Using it gives +3 Chamber and −2 Tomas. Releasing the register gives +1 Chamber. Invoking privilege gives +2 Tomas and −3 Chamber. April’s optional foreign audience permits Mera talks or patrol refits costing one Coast. Skipping leaves both preparations absent.

Only Port signed by June lets the engineers proceed. A missing Training signature at June close removes the yard pact’s three deputies. Training in July can benefit students without rewriting that promise. The king’s command motive gains one authority if Port was released by then.

### July to September

Inland relief gives River +2, Inland +2, Coast −1. Coastal relief gives Lantern +2, Coast +2, Inland −1. The whip can meet if a debt or yard pact exists or regional standing differs. An earlier debt pact allows +2 Chamber. Training funded by June under the yard pact allows +2 Coast. The revised delivery route adds up to two to the weaker territory. Only one negotiation is available.

Survey terms are in section 6. After July, restarting the harbour needs two Energy and gives Coast +2 plus a wartime resupply condition. Conserving power gives Coast −1 and Chamber −1. September closes with the maturity, the reserve test and a report on the two faiths.

### October to December

Independent household auditing gives Chamber +2, Elin +1 and Tomas −2. Retaining Tomas gives Tomas +2 and Chamber −2. The Speaker may ask for protection. Parliamentary escorts retain civilian control. Giving General Varo sole access adds two Chamber points and creates coup risk. Skipping keeps control with the Speaker.

The relief-road audience appears while cash is below 1,500M and confidence below 106. The check uses actual cash and current votes. Joint escorts give Chamber +2. Armed clearance gives −2 and creates the civil-war condition. Skipping does not authorise clearance. The fleet and Tal have separate decisions. Their order can affect availability.

## 6. Foreign affairs and final outcomes

### Equipment and trade since 030

The Assembly can order patrol drives through June for 85M. Coastal approval rises immediately. Delivery at the next quarter supplies the equipment condition. A spring refit supplies that same condition from July, never two. The Crown can lease a mobile harbour battery through June for 50M and one authority. Delivery makes a third choice available during August. Dispatching it keeps the ramp and medical refrigeration running, adds one Coast and satisfies August supply without drawing strategic stock. Approval alone cannot do so.

Mera standing equals the summit crew amendment + direct crew contact + mediation + survey accord + guaranteed fishing + independent inspectors − patrol drive procurement − twice a war mandate. Each term is a flag worth one before weighting. In July a survey accord or protected fishing opens a freight proposal. At standing 2 or above, 106 votes and with funding, spend 25M to exchange berths. Karsin accepts the shared seal. Lower standing can be repaired through independent cargo checks in Q2 or Q3 for 15M, one authority and one Coast point. War or an ordinary standstill closes the route.

The agreement removes July and August’s 5% route reduction just like existing ferry protection. The monthly economic sample uses a temporary route plan. No ferry receipt, additional fee or second capacity bonus is created. Trade still depends on output. Karsin’s behaviour is scripted and responds to decisions. No foreign state runs an autonomous turn.


Karsin claims the survey waters of East Sound. Mera can mediate for fishing crews. The national briefing displays a dated situation through the current session and one authored dispatch. It is a read-only interpretation of current choices. A motion, an authorised war and a ceasefire produce distinct messages. Karsin and Mera do not independently run economies or take hidden turns.

1. Mera talks in April unlock a July joint survey (+2 Coast). Refit instead supplies one readiness condition.
2. A regular standstill costs two Coast. Tarin’s crew agreement can reduce the loss to one and keep fishing passage. A motion simply reveals Passage. If July posts without a signed mandate or settlement, the regular standstill applies once.
3. Passage requires 106 votes in July, 180M in Q3 and another 180M in Q4. Winter cost remains even after a ceasefire. The August harbour restart matters independently of April.
4. In October, hold, spend two Energy on the last convoy or accept a ceasefire (−1 Coast). If no choice is made, only existing readiness counts. A depot transfer alone does not dispatch a convoy.
5. A ceasefire overrides combat resolution. Otherwise two or three of operational patrols, lit port and convoy win access. Zero or one means defeat. Peaceful outcomes distinguish a joint survey, protected fishing and ordinary standstill.

**December composes results in order.** A military victory can coexist with a confidence defeat. Fiscal stress alone cannot produce a war. The inequalities below use unrounded closing values. M denotes million crowns.

| Layer | Condition | Result |
|---|---|---|
| Domestic | Cash <900M **and** Q4 real output <19,500M | Economic crash. If clearance was ordered and votes <106, the domestic paragraph becomes civil war. |
| Domestic | Cash ≥1,500M, votes ≥106, no Passage and at least two Q4 targets among real output ≥20,850M, exports ≥5,080M and jobs ≥7,750,000 | Economic powerhouse. A ceasefire after war still has Passage. |
| Domestic | Neither condition | No exceptional domestic paragraph. |
| External | Signed action and readiness above | Accord, safe passage, standstill, ceasefire, victory or defeat. No retroactive choice on old saves. |
| Constitution | Votes <106 and Varo’s mandate | Military coup. Otherwise a lost majority removes Tal, not the king. |
| Constitution | Majority retained | With war or an exceptional domestic outcome, Tal retains confidence. Otherwise Grid and a faith gap ≤1 yield a winter accord. Other cases produce a narrow settlement. |

The winter accord’s faith threshold differs from the voting tolerance. Elin always has a message. During a coup she calls about preserving the vote. Personal cabinet letters follow the year’s choices. December offers no playable 2051, full-authority takeover or general succession system yet.

## 7. Energy, forecasts and the ledger

**Units.** Simulation money is integer thousands of crowns. Divide by 1,000 to display millions. A displayed 1,500M is 1,500,000 internally. Rates and indexed quantities generally use 10,000 for 100%. Jobs count people. Parliament counts deputies. Emergency energy units have no currency conversion.

**Monthly emergency supply.** Add one monthly unit, plus one in January–March if Fuel is signed, plus one from the quarter after Grid is signed. Demand is two in January, February, July, August and December, otherwise one. Closing stock is opening stock plus supply less demand clamped to 0–8. Unmet demand is the positive excess of demand over stock plus supply. Exactly empty can still mean fully served. Each shortage month costs one Chamber point. Reserve outlook uses the same monthly functions without inventing future draws.

**Budget.** Receipts initially comprise payroll-related tax 1,600M, consumption 1,500M, business 900M, import 500M and energy 500M. Operations are payroll 1,500M, benefits 950M, health and education 800M, defence 600M, energy support 450M and other 300M. Benefits increase by 25M per unemployment percentage point over 14.2%. Levy and Tariff affect the budget before posting.

| Opening calculation | M crowns |
|---|---:|
| Cash | 2,800.0 |
| Receipts | +5,000.0 |
| Operations | −4,600.0 |
| Interest on 40,680M domestic at 1.5% per quarter | −610.2 |
| Interest on 20,000M foreign at 1% per quarter | −200.0 |
| Net ordinary change | −410.2 |
| Baseline close | 2,389.8 |

    ordinary net = revenue − operations − interest
    fiscal balance = ordinary net − active policy fees
    cash close = opening cash + fiscal balance + new issues − principal redeemed + net ownership proceeds

Preview copies the signed plan and can add one hypothetical file. It is not an eligibility check. If a month is already posted at an interruption, its signed cost is added back in the remaining-close calculation to avoid double posting. Divide ordinary net into three monthly entries using floor for months one and two, and the exact remainder for month three. For −410,200 these are −136,734, −136,734 and −136,732. Fees, borrowing proceeds and maturity post on the third month. A ledger row records opening cash, fees, principal due and close. A monthly row records month, signed cost, close, opening stock, supply, demand and closing stock. Cash subtracts signed cost.

**Availability.** For calibration 032, reject a new expense only when its projection falls under 900M and worsens the current forecast. Older calibrations use 1,500M. Below 1,500M the three-vote penalty and prosperity condition still apply. Emergency energy limits physical dispatches, never Assembly votes. This allows recovery during a shortfall. It is a current-quarter check, not a guarantee for later fees. At every close below 1,500M, lose three Chamber points. This can recur. Debt principal is a balance-sheet payment, never an operating expense.

- Notes issues 1,200M once. Coupon starts next quarter at issue × (opening policy rate + spread) / 40,000. At opening that is 33.6M. Exclude this principal from the ordinary domestic interest base once issued. Do not double-charge it.
- Without Bond, September redeems 600M, reducing debt and cash once. Bond keeps principal outstanding and costs 15M each quarter from signature through December. Its incremental September benefit if signed then is 585M.
- Household confidence below 45 loses one Chamber point at settlement. At least 50 adds one. This is assessed separately from outages, pact expiry and the protected reserve.

## 8. Production, households, trade and credit

The model is deterministic. Read [sim/economy.gd](sim/economy.gd) for exact rounding and operation order. Monthly values are estimates of a quarter’s production at that month’s conditions. The quarter uses their mean, never their sum. Section 9 lists opening weights. Details below use code units except where labelled M.

### One month

1. Compute shortage fraction `g = unmet / demand`. Commercial electricity starts at 40 domestic and 60 imported. Starting the quarter after Grid, ten units switch to domestic. The import bill is 10M per imported unit. This is separate from the 0–8 strategic store.
2. Route factor `r` is 0.95 in July and August unless Ferries or Freight is active that quarter. Otherwise it is 1. Let `p = (FX − 10000) × 0.00001`. Policy names below are 1 when active and 0 otherwise. Round each price update.
3. Food price multiplies by `1.005 + p + .04g − .004 Water − .003 Ice`. Housing multiplies by `1.004 − .003 Rooms`. Energy moves halfway to `10000 + 700 Tariff + 1300g − 200 Grid + .4(FX − 10000)`, using the operational Grid. Transport multiplies by `1.003 + p + .1(1−r) + .02g`. Other prices multiply by 1.003.
4. CPI weights are 28/24/12/12/24%. Inflation is CPI relative to the backcast `10000 / 1.126^((13−month)/12)`, in basis points. Real pay is pay × 10000 / CPI. Disposable pay is `pay × (0.92 − .00003(rate−800) + .022 Rebate) / .92`. Food and housing affordability are 5500 and 4600 times disposable pay divided by their prices.
5. For each sector, ceiling = capacity × (1 − import dependency × (1−r)) × (1 − power dependency × g). Use fractions for dependencies. Public services ignore the outage term. Market services demand gets +1% with Rebate. Take the rounded minimum of ceiling and adjusted demand, allocate it to industries by largest remainders, then apply industry increments. Add each increment to the parent exactly once.
6. Exports sum rounded contributions of 5,000M × export weight × r × output / opening quarterly output. Non-power imports are 4,800M × r × the ratio of current to opening import-weighted production. Add the power bill once. The engine stores monthly output, prices, shortages and trade for settlement and replay.

### Closing the quarter

- Each sector’s real output is its rounded three-month mean. Employment moves 35% toward opening jobs × real output / opening output × 10000 / productivity. Allocate jobs and quarterly output to child industries by their observed three-month weights. Largest remainder ties follow file order. Never count the children again in GDP.
- For the next quarter, capacity grows 0.4%, plus one percentage point for agriculture under Water. Construction gets 50M additional capacity and demand in the quarter Grid is signed, for subsequent production. Demand growth in percent is `clamp(.4 + .04(confidence−48) − .0012(rate−800) + water bonus − levy drag, −8, 8)`. Water bonus is 1 for agriculture. Levy drag is .5 for manufacturing. Productivity rises 0.2%. Unemployment uses a nine-million labour force.
- Mean exports less mean imports, minus 200M plus 400M of fixed flows, give external balance. The central bank changes reserves by half the balance subject to the zero floor. Opening reserves are 7,200M. FX multiplies by one plus `clamp((reserve change−balance)/10000000 − .000025(rate−800), −.08, .08)`. Foreign principal becomes `2000 × FX`. Revaluation alone does not move Treasury cash.
- Nominal production prices agriculture at food, construction at housing, energy at power, transport at transport and other sectors at the other-price index. Replace the oldest nominal quarter in the four-quarter GDP window. Reported real growth compares with the 20,500M opening quarter. It is not quarter-on-quarter growth. Debt spread is `clamp(320 + 6(debt/GDP in percent−74), 100, 2000)` basis points.
- The policy rate moves at most 100 basis points toward `max(0, 400 + .5(inflation−400) − .25(unemployment−1000))`. Pay captures 60% of quarterly CPI change. Low-income buying power uses weights 35/30/18/7/10% and adds 350 index points with Rebate.
- Household confidence is rounded and clamped to 0–100 from `48 + .02(food−5500) − .025(unemployment−1420) + .006(low_income−10000)`. It affects the next quarter’s demand and tax base. Food here is the affordability index.
- For the next budget, income factor is jobs / 7,722,000 × pay / 10000. Multiply the opening payroll receipt by this factor and consumption by the same factor times `1 + .002(confidence−48)`. Business scales with nominal output / 20,500M, import receipts with imports / 5,400M × FX / 10000, and energy receipts with energy output / 1,640M.

**Limits.** This is a linked macro model for a political game. The sector assignments are operating proxies. Venn’s clinics can improve Health reported under Lyr. Static seat shares and demographics are scenario assumptions. The four reports sum to 18.4M residents, 210 seats and 112 coalition deputies. No household survey, transaction-level banking, autonomous migration or separate income-side GDP model is implied.

### Lasting investments in new reigns

Council and Treasury both open National development. The three numbers count gains since accession. Zero means no new gain. Opened works keep delivering through December. There is no 2051 simulation. Signing authorises payments and changes local standing immediately. The Treasury checks this quarter only. No production benefit applies during construction.

| Project | Why build it | Timing and lasting benefit |
|---|---|---|
| Daran Technical University | Let local technicians qualify without moving | Assembly, Education. Two quarters at 75M each. Knowledge +2 gives Technology +6% |
| Engineering lab | Certify designs for local workshops | Assembly, Education. Only a January campus can finish in time to propose this in July. One quarter at 55M. Knowledge +1 and Engineering +1 add 3 percentage points to Technology and 1 to Manufacturing |
| Venn foundry | Fill casting orders locally | Assembly, Industry. Two quarters at 65M each. Engineering +2 gives Manufacturing +2% |
| Royal freight siding | Let cargo reach the quay directly at the expense of passenger priority | Royal decrees, Transport. One quarter at 70M, two authority. Logistics +2 gives Transport +4% |

For every monthly sample, sum gains for projects whose signing quarter plus construction duration is at most the sample quarter. Multiply both base capacity and demand for that sector by one plus the summed percentage and round each once. Then run the usual route, power, demand and industry calculations. Restore the base levels before growth. The multiplier never compounds with itself. The engine derives jobs, tax, trade and employment from actual production. There are no extra job awards. Earlier temporary programs retain their original durations.

For example a January university costs 75M in March and June. July classes raise a hypothetical unconstrained 820M technology sector to 869.2M. The lab can be funded in July and opens in October. On that same base, the combined result is 893.8M. Delaying university approval until April still allows a winter opening. The lab then stays hidden because no construction quarter remains before the last production period.

The December estimate runs the remaining months on an isolated copy. A proposal estimate also applies that proposal. It includes future payments, debt, scheduled supply and default events. It omits future orders, discretionary draws and dialogue responses. The vote count displayed is current. Opening news describes completed sites. It does not promise particular hiring or income. Opened projects and estimates are derived from receipts, never a second saved balance.

## 9. Policy effects, gates and live tables

A fee is charged every active quarter beginning in the signature quarter. Zero fee does not mean zero economic impact. “Through Q4” means each remaining quarter of this scenario. A stated two-quarter duration can run past December. The prototype posts only those quarters that are actually played. Last Q is the final signing opportunity. The counter column shows immediate shifts including the two special energy transfers. The independent column excludes hearings, sponsors and recovery votes. Royal decrees never need Assembly support.

**Additional gates.** Audit requires manifest, register or witness. Port must precede Grid. Extension requires two closed Grid quarters. A Q1 signature permits Q3 expansion, Q2 permits Q4, Q3 leaves no expansion window. Freight and Passage open in Q3 only. Passage requires a motion. Stores requires Passage, Q4, less than two Energy and an unresolved fleet decision. Signed items remain records. An expansion can never be funded by merely previewing its parent.

**Effects beyond the fee and counters**

| IDs | Further effect |
|---|---|
| Fuel, Port, Grid, Extension | January transfers and monthly supply, prerequisite, construction and power substitution, one returned reserve unit capped at eight respectively. Grid’s operational benefit starts after its first quarter. The completion headline follows the second. |
| Bond, Notes, Levy, Tariff, Rebate | Refinancing, cash issue, business receipts ×1.10 with manufacturing drag, 120M lower quarterly energy support with higher prices, disposable pay and market demand effects respectively. |
| Water, Ice, Rooms | Water improves agricultural capacity, demand and food prices. Ice adds 8% Fisheries and reduces food-price growth. Rooms adds 3% Tourism and slows housing-price growth. |
| Training, Tools, Clinics | Training adds 2% Technology and 3.5% Education and can satisfy the June pledge. Tools adds 6% Machinery from the following quarter through year end. Clinics adds 4% Health while active. |
| Freight, Ferries | Each protects summer routing while active. Freight also adds 3% Transport. There is no stacked route bonus. |
| Audit, Halls | Published evidence and joint halls have immediate political effects. Their financial costs follow the table. They do not introduce an extra corruption or religious economy. |
| Passage, Stores | First commits the country to war. Second moves reserve stock. Supplying the fleet still requires an actual order. |

The following reference is checked against the loaded game tables. Edit the source data first. Read the timing notes above as part of each entry.

<!-- BEGIN LIVE TABLES -->

### Royal decrees

| ID and file | Portfolio · district | Fee M × quarters | Authority | Last Q | Immediate counters | Independent votes |
|---|---|---|---|---|---|---|
| `Fuel` Release the emergency reserve | Health · Venn | 40 × 1 | 1 | 1 | Inland +2, Coast -1 | — |
| `Port` Lift the household hold | Transport · Cavo | 65 × 1 | 2 | 2 | Tomas -2, Inland +1, Coast +1 | — |
| `Halls` Open both faiths’ halls | Relief · Lyr | 45 × 2 | 2 | 3 | River +2, Lantern +2 | — |
| `Ferries` Reserve the ferry fleet | Transport · Cavo | 55 × 1 | 1 | 4 | Coast +3, Tomas -1 | — |
| `Audit` Publish the manifests | Government · Lyr | 20 × 1 | 1 | 4 | Chamber +3, Elin +1, Tomas -2 | — |
| `Water` Protect inland wells | Energy · Daran | 50 × 2 | 1 | 3 | Inland +2, River +1, Coast -1 | — |
| `Ice` Reopen the ice works | Industry · Cavo | 35 × 2 | 1 | 3 | Coast +1 | — |
| `Rooms` Open the royal guesthouses | Relief · Lyr | 20 × 2 | 1 | 3 | Tomas -1, Inland +1 | — |
| `Freight` Prioritise freight sailings | Transport · Cavo | 15 × 1 | 1 | 3 | Coast -1 | — |
| `Stores` Release naval depot stocks | Defence · Cavo | 45 × 1 | 1 | 4 | Coast -1, Energy +2 | — |
| `Siding` Reconnect the royal freight siding | Transport · Cavo | 70 × 1 | 2 | 3 | Inland -1, Coast +1 | — |
| `Battery` Lease a mobile harbour battery | Defence · Cavo | 50 × 1 | 1 | 2 | Coast +1, Inland -1 | — |
| `Observers` Admit independent cargo inspectors | Diplomacy · Cavo | 15 × 1 | 1 | 3 | Coast -1 | — |
| `Sun` Lease the royal roofs for solar power | Energy · Daran | 55 × 2 | 2 | 2 | Inland +2, Chamber -1 | — |
| `Cells` Commission neighbourhood battery banks | Energy · Venn | 65 × 1 | 2 | 3 | Inland +1 | — |
| `Radar` Connect civilian and air force radar | Defence · Lyr | 45 × 1 | 2 | 2 | Chamber -1, Coast +1 | — |
| `Strip` Restore the north runway at Kes | Defence · Daran | 60 × 2 | 2 | 1 | Inland +1, Chamber -1 | — |
| `Reserve` Train a territorial engineering reserve | Defence · Venn | 35 × 1 | 1 | 2 | Inland +1, Coast -1 | — |
| `Trust` Grant a long lease to the Kes cooperative | Government · Daran | 25 × 1 | 2 | 4 | Inland +2, Chamber -1 | — |
| `Rent` Auction a ten-year hangar lease | Government · Daran | 0 × 1 | 2 | 4 | Inland -2, Chamber +1 | — |

### Assembly

| ID and file | Portfolio · district | Fee M × quarters | Authority | Last Q | Immediate counters | Independent votes |
|---|---|---|---|---|---|---|
| `Grid` Commission the substation | Energy · Venn | 140 × 2 | 0 | 3 | Inland +3, Chamber +1 | +2 |
| `Bond` Seek a refinancing vote | Finance · Lyr | 15 × through Q4 | 0 | 3 | Chamber -1 | +1 |
| `Levy` Business surcharge | Finance · Lyr | 0 × 2 | 0 | 4 | Chamber -1 | +0 |
| `Tariff` Reduce energy subsidies | Finance · Venn | 0 × 2 | 0 | 4 | Inland -1 | +0 |
| `Rebate` Household credit | Relief · Daran | 85 × 2 | 0 | 4 | Inland +1 | +2 |
| `Notes` Issue domestic notes | Finance · Lyr | 0 × 1 | 0 | 4 | Chamber -1 | +1 |
| `Tools` Order machine tools | Industry · Venn | 95 × 1 | 0 | 3 | Chamber +1 | +2 |
| `Clinics` Staff the night clinics | Health · Venn | 55 × 2 | 0 | 3 | Inland +1 | +3 |
| `Training` Fund apprenticeships | Industry · Daran | 48 × 2 | 0 | 3 | Chamber +1 | +2 |
| `Extension` Connect the maternity wing | Health · Venn | 60 × 1 | 0 | 4 | Inland +1, Energy +1 | +2 |
| `Passage` Authorise the armed crossing | Defence · Cavo | 180 × 2 | 0 | 3 | Chamber -1 | +0 |
| `University` Open Daran Technical University | Education · Daran | 75 × 2 | 0 | 2 | Inland +1 | +2 |
| `Lab` Fit out the engineering lab | Education · Daran | 55 × 1 | 0 | 3 | Inland +1 | +2 |
| `Foundry` Refit the Venn foundry | Industry · Venn | 65 × 2 | 0 | 2 | Inland +1 | +2 |
| `Drives` Order modular patrol drives | Defence · Cavo | 85 × 1 | 0 | 2 | Coast +1 | +2 |
| `Corridor` Ratify the Mera freight agreement | Diplomacy · Cavo | 25 × 1 | 0 | 3 | Coast +2, Inland -1 | +2 |
| `Sell` Privatise the national charging network | Ownership · Cavo | 10 × 1 | 3 | 4 | Coast +2, Inland -1 | +2 |
| `Buy` Nationalise the charging network | Ownership · Cavo | 10 × 1 | 3 | 4 | Inland +2, Coast -1 | +2 |
| `Tuition` Guarantee tuition-free technical college | Education · Daran | 65 × 1 | 2 | 4 | Inland +2, Chamber -1 | +2 |
| `Dual` Adopt paid industry placements | Education · Venn | 35 × 1 | 2 | 4 | Chamber +1, Inland -1 | +2 |
| `Visas` Recognise foreign professional licences | Migration · Venn | 35 × 1 | 2 | 4 | Coast +1, Inland -1 | +2 |
| `Return` Fund voluntary return and resettlement | Migration · Daran | 45 × 1 | 2 | 4 | Inland +2, Coast -1 | +2 |
| `Civil` Place Assembly protection under civilian command | Security · Lyr | 45 × 1 | 2 | 4 | Chamber +1, Tomas +1 | +2 |
| `Guard` Establish a joint emergency command | Security · Lyr | 25 × 1 | 2 | 4 | Chamber +2, River -1 | +2 |
| `Privacy` Require warrants for location records | Liberties · Lyr | 22 × 1 | 2 | 4 | River +1, Lantern +1, Chamber -1 | +2 |
| `Open` Guarantee access to public contracts | Liberties · Lyr | 18 × 1 | 2 | 4 | Chamber +2, Tomas -1 | +2 |
| `Heat` Convert district heating to ground loops | Energy · Lyr | 70 × 2 | 1 | 2 | Inland +1, Chamber +1 | +3 |
| `Appeal` Guarantee a human review of automated decisions | Liberties · Lyr | 15 × through Q4 | 1 | 3 | Chamber +1, Coast +1 | +2 |

### District travel grant

Next quarter, ordinary claims cost 20M and high claims cost 45M.

### Cabinet memory weights

- **Elena Marović** — books_pact +1, blind_review +2, recused +1, shared_desk +1, clearance -1.
- **Rima Sol** — students +1, union_talk +1, apprentice_chair +2, joint_minutes +1, Training +1, Freight -1, shared_desk +1.
- **Tarin Vale** — mera +1, crew_line +2, official_line +1, safe_return +1, Passage -2, truce +1.
- **Iven Tal** — register +1, witness +1, guard_mandate -2, relief_talks +1, shared_desk +2, tal_floor +1, separate_record +1.
- **Borel Kest** — Sun +2, Cells +1, Grid +1.
- **Adel Renn** — Radar +1, Strip +2, Reserve +1.
- **Ina Ser** — Appeal +2, Radar -1, register +1.
- **Milo Arven** — Strip +1, Reserve +1, Rent -1.
- **Nara Vey** — Fuel +1, Clinics +2, bus_local +1.

### Opening industries by operating district

| Sector | District | Quarterly M | Jobs | Import / power / export % | Industry shares % |
|---|---|---|---|---|---|
| Agriculture | Daran | 2050 | 1120000 | 15 / 20 / 12 | Crops 80, Fisheries 20 |
| Manufacturing | Venn | 4100 | 1420000 | 45 / 75 / 34 | Food processing 25, Steel 20, Machinery 25, Chemicals 15, Defence industry 15 |
| Construction | Venn | 1640 | 620000 | 25 / 45 / 2 | Building 70, Materials 30 |
| Market services | Lyr | 5125 | 2010000 | 12 / 30 / 12 | Banking 25, Retail 50, Tourism 25 |
| Energy | Venn | 1640 | 290000 | 60 / 90 / 6 | Electricity 60, Hydrocarbons 40 |
| Mining | Daran | 1025 | 270000 | 20 / 70 / 12 | Mining 100 |
| Transport | Cavo | 2050 | 740000 | 40 / 65 / 12 | Transport 100 |
| Public services | Lyr | 2050 | 950000 | 10 / 35 / 0 | Health 55, Education 45 |
| Technology | Lyr | 820 | 302000 | 30 / 55 / 10 | Technology 100 |

<!-- END LIVE TABLES -->

### Reading a decision in 032

The Council lists unsigned proposals only. A legal replacement stays hidden until its prerequisites are real. Open the law register for proposals, current law and replaced texts. Every successful Assembly measure also appears under Passed bills. Non-law measures remain in the Gazette. Development separates investment options from construction and operating sites. The December estimate assumes no further orders, votes or emergency draws. It can change when a call is answered.

**Compare.** The two columns settle separate copies of the same quarter with and without the proposed order. A blocked proposal is hypothetical. Only the preview bypasses permission checks. The engine computes cash, employment, annual inflation, household confidence, government votes and remaining energy. The term sheet separately lists support on signing, timing and the bill’s own vote. The model never credits jobs directly on approval.

**Regional feedback.** Group the actual and starting output totals from the quarterly report by political region. Inland contains Venn and Daran. Coast contains Cavo and Lyr. At or above 103% of starting output, support rises by one that quarter. At or below 97% it falls by one. No effect inside the band. If both move in the same direction, Chamber moves by one in that direction. This runs before household confidence and other closing adjustments. Normal opinion bounds apply. A region can earn the change again while its production stays high. There is no second output or employment award.

**Negotiated votes.** In Q1–Q3 a bill with 102–105 supporters can gain four bill-only votes through a binding district travel agreement. The public hearing remains a separate free option at 103–105. One agreement can pass each quarter. The deal and bill are accepted together. A failed attempt removes the offer without posting anything. The bill’s own effects still apply. In the following quarter hospital fares cost 45M when (campaign seed + payment quarter) is divisible by three, otherwise 20M. The offer shows both costs before a signature. Each quarter has a one-in-three high cost across seeds. Within a campaign the results are correlated. The payment is included in forecast, closing fees and replay even if a law is replaced. It can put cash below reserve. No deal is made in Q4.

**Precision and compatibility.** 032 uses twelve precomputed CPI factors scaled by one billion and a weighted 65 to 35 employment calculation. Earlier versions retain pow and lerpf. Other operations use rounded floating point. Full Windows to Linux parity has not been demonstrated. A saved risk seed and the deal dates reproduce the payments. Government opinions are stored, while the economic ledger is replayed.

**Story.** At the proclamation identity 0, 1 and 2 select King, Queen or Sovereign with matching pronouns. This has no economic effect. Once per quarter Tal has a short audience. Engineering, depot and accounts experience give different ways to link the records. The choice is remembered. In autumn Tomas identifies Mira Senn, the carrier owner and foundation trustee. The duplicated charge, testimony, released register, choice of auditor and follow-up procedure change the review. No family member engineered the delay for personal gain.

## 10. State, narrative and command flow

**Runtime.** The main scene instantiates the Palace control with court.gd. It inherits the theme and view helpers from ui/royal_view.gd. ui/folio.gd groups full rows after layout. Crown is a RefCounted domain object. It owns the campaign dictionary `s`. Economy works on `s.econ`. The UI reads projections and submits actions. The old 2027 game has a separate scene. It does not own new-game rules.

| State | Meaning and write boundary |
|---|---|
| identity, risk, deals | Form of address, persistent campaign seed and mapping of bill IDs to agreement quarters in 032. |
| king, flags, opinions, pools | Biography, choices, bounded opinions and live resources. get_var also exposes derived rapport, milestones and economic indicators. Dates are stored in signed, not in boolean truth values. |
| turn, months, offset, pending | Session 1–4 or review 5. Offset represents pre-monthly history. Pending is empty, february or august. Only the matching answer resumes an interrupted quarter. |
| signed, news, ledger | One signature quarter per ID, newest-first headlines and closed-quarter cash facts. A headline is not proof of payment. |
| econ | first active quarter, receipts, prices, output, employment, capacities, demand, debt, FX, rolling estimates, monthly history and quarterly reports. |
| schema, calibration, politics, old_final, debug | World format, equation version, voting version, optional historical final-count protection and debug status. No scene node or active Ink stack is required to resume a saved board. |

**Speaker markup.** In content/reign.ink, prefix a spoken line with the speaker name and two adjacent colons. Leave narration and choice labels unmarked. The UI separates that prefix in court.dialogue and displays an optional portrait from FACES. Use You for the player. Conditional branches that print no text produce no speaker card. The role and scene purpose belong in the opening or CONTEXT. Recompile the JSON before testing.

**Authored story.** court.begin creates an Ink story from the compiled JSON, binds four functions, chooses a knot and renders until a choice or ending. GetVar reads an integer, SetFlag writes a fact, Shift adjusts a bounded pool or opinion and TriggerDecree reuses the legal enactment check. Ink cannot directly credit Treasury cash. Presentation interpolates the king’s name and offers glossary terms. Shared seasonal events converge while facts change later lines. Optional scenes have separate gates in Crown and court. The original English source is content/reign.ink.

**Policy authoring.** The council and extensions JSON objects use named fields. Crown.read_policies calls sim/policy.gd to pack earlier model tables. Crown.policy returns a typed view to the active screens, eligibility checks, forecasts and enactment code. The historical, project, statute and update layers still use their existing positional schemas. Never change the order of a legacy row.

**Execution order.** revealed controls discovery, docket selects institution and subject, division estimates bill support, forecast evaluates affordability, blocked checks legality, trigger_decree checks again before recording. A file rejected for one reason may still fail another check later. The order of signed bills can change the next majority. A minister’s endorsement can change a projected vote without rewriting a prior division.

**Time boundary.** court.close2050 calls run_months with the expected turn. If it pauses, write the checkpoint and open the urgent knot. finish_chapter resumes with its ID. Once all three postings exist, settle, update confidence, record the ledger, resolve dated promises and pressures, increment the turn, then refresh authority. next_audience starts the next milestone. The simulation shortcut close_turn bypasses authored answers. Do not use it to claim a complete narrative playtest.

## 11. Save compatibility and replay

Current manual file is `user://hope036.json`. Automatic interruptions use `user://hope036.json.auto`. These are Godot user data paths, outside the project. A validated automatic save rotates the prior two copies into .auto.1 and .auto.2. Resume latest tries each in order. Manual saves replace only the manual slot. Resume an audience from the beginning of its conversation. Before a scene the automatic slot stores resume_scene. Loading removes the marker before entering Ink. A pending monthly call takes priority. At a quarter close, the next seasonal scene or the December board is saved. Starting another reign replaces the automatic slot. There is no mid-sentence save.

- save_game writes a temporary file, closes it, checks read_save and renames on success. A failed read leaves the active campaign unchanged. Use an isolated path for tests.
- The loader validates structure, integer counts, legal chronology for selected special projects, month counts and arithmetic, bounded resource pools and quarterly receipts. It rebuilds the economy using the original calibration and signed quarters. Compare reports and cash changes exactly. An imported government history is not exhaustively re-simulated from every line of dialogue.
- Schema 2050 is separate from release version. Current calibration 032 uses new math, district responses and travel agreements. The older reign picker includes manual and automatic slots from 0.3.0 through 0.3.5. Calibration 031 extends 030 in sim/charter.gd. Version 0.3.0 imports keep 29 measures, a six-point cap and three or four recovery. Calibration 030 extends 029 via sim/living.gd. For internal regression tests only, 0.2.9 slots retain 029, its 25 measures, original reactions and two-point refresh. The shared Ink text may change. New seasonal invitations and policies require a fresh 030 reign. Calibration 029 extends sim/economy.gd in sim/development.gd. Imports from 0.2.8 and earlier using 023 retain sim/economy.gd, 21 files, no new construction options and the requirement to meet all three growth targets. Earlier 022 games use sim/economy022.gd and content/v022, twelve proposals and the original vote rule. Older saves containing econ without a calibration are interpreted as 022. Pre-economic history keeps former receipts and starts the newer model at a full-quarter boundary. The original 2027 schema remains isolated.
- Current politics version 2 applies to ongoing 023 imports. An earlier completed campaign keeps its historical confidence calculation. No meeting or promise is invented on migration. Earlier releases remain in their own slots. Back up copies before testing.

## 12. Worked checks and boundaries

1. **No new orders.** Fresh Q1 starts 2,800M and closes 2,389.8M. First month closes 2,663.266M. On the automatic checkpoint the forecast must still show 2,389.8M. With the simulation shortcut and no optional actions, the Q3 no-action forecast is 1,059.943M. Recovery votes and reserve logic are separate.
2. **Hospital.** Sign Port then Grid on a fresh simulation. Q1 fees are 205M and Q1 close is 2,184.8M. Q2 has a second 140M instalment. The expansion is still hidden at the Q2 start. The date gate opens in Q3. Money and support still apply.
3. **War.** A signed Bond and Passage alone cost 195M in Q4. The ceasefire changes the outcome but does not cancel that fee. Activating Stores adds 45M and two Energy without a readiness point. A separate convoy order uses those two units and adds readiness.
4. **Resumption.** Save between meetings, reopen and compare the ledger, signed dates, next invitation and next legal action. Reopening a file, glossary or profile must not advance time. Never alter the save to force a passing result.

5. **Appeal.** Sponsor in Q2 for one authority. Three instalments of 15M total 45M. Q3 sponsorship costs 30M in total. Q4 is too late to introduce the bill. This stand-alone right appears under Passed bills alongside appropriations. In force and Replaced only track mutually exclusive laws.
6. **District travel.** A Q1 bargain with seed 1 costs 45M in Q2 since (1 + 2) is divisible by three. Seeds 2 and 3 each cost 20M. The four votes apply to one bill and the expense posts once.
7. **Security.** Civil in force before the Speaker’s meeting removes the Guard choice. Guard legislation alone never hands Varo the keys. Assigning protection locks further changes to security laws.
8. **Faith.** River +2 and Lantern 0 cost no votes. Their gap of two misses the winter accord, which requires Grid and a gap at most one alongside the ordinary confidence outcome.
9. **January and July.** Stopping the crew creates stay_work. Limited access creates split_work. July explains the expense or access in prose. Neither creates a separate public charge. The estate contractor also carried Venn freight. See October for the reconciliation.
10. **Press office.** Either opening ruling makes the disputed photograph available in the July Council. Publishing a redacted correction adds one Chamber point. Giving the evidence to the Speaker privately adds one Inland point. Either closes the invitation, changes Gazette coverage and returns in October. It does not alter the April register decision.
11. **December.** The illustrative Q5 figure reuses forecast with outstanding payments, unchanged rates, no new orders and no additional maturity. It holds confidence steady and simulates only seasonal emergency draws and Grid. No thirteenth month posts.

The user’s durable design constraints are recorded in [AGENTS.md](AGENTS.md). [Tests](docs/development/TEST_PLAN.md) distinguish real interactive runs from isolated checks. [Current state](docs/development/CURRENT_STATE.md) distinguishes implemented features from future work.
