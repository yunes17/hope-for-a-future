# Hope for a Future • 0.3.4

**Resuming development?** Start with [AGENTS.md](AGENTS.md), [current state](docs/development/CURRENT_STATE.md) and [the handoff](docs/development/HANDOFF.md). [Game rules and engine](GAME_RULES_AND_ENGINE.md) explains all active systems and contains spoilers.

Extract to a fresh directory. Import project.godot in Godot 4.8 standard, let the editor finish importing, then press F5. Choose Begin a reign. All play is offline. The Ink source has already been compiled.

## New in 0.3.4

Use the map to explore Varenna. The two arrows beside the district name change the highlighted district. Select a district to open its report. Council holds the proposals and invitations. Briefing shows one issue at a time, with six subject tabs and left and right arrows. Treasury compares opening and closing cash and itemises what changed.

Look for the hospital windows in Venn, freight at Cavo and ships in East Sound. The small book, disk and menu icons are in the top right. The header compares the latest government figures with the previous desk visit.

In January, Tal explains his majority before you call Leda. In April, compare the ward report with the ferry dispatcher’s statement. Personal conversations show speaker names and roles. Your lines use teal. The painted title cards bring a letter from the previous quarter. Use **Quarter letters** at seasonal hearings to read the last three reports. Royal orders have a signature step that you can leave without spending authority. Assembly proposals still go to a vote.

Choose a name and form of address at the proclamation. Select any district on the larger map. Use the arrows on long cards. The standalone game starts fullscreen. F11 switches to a window and back. Sound can be muted from the main menu.

**Council → Laws of the realm** separates proposals, laws in force and replaced laws. Open a proposal, read its terms and choose **Compare jobs, prices, cash and votes**. The two columns assume you issue no other orders. For a close vote in January through September, compare a free public hearing with a travel fund that will be billed next quarter. Tal also has a new conversation each quarter.

**Windows** users can unpack the separate x64 build into one directory and run Hope.exe beside Hope.pck. The source project has a Windows Desktop preset. The archived game is available to users with an original save.

### Starting a campaign

Start a new reign for the latest rules. Open **Council → Laws of the realm**. Choose a proposal, read the likely effects, then check sponsorship, cash and votes. Authority starts at eight and refills completely every quarter. A district opens on Overview with separate Residents, Industry and Laws & orders pages. Hover over compact totals for the full numbers. Calendar entries accompany seasonal transitions and remain in the Gazette.

### Other council business

 Projects change support on approval. The briefing shows the public mood, military readiness and Mera’s terms. Open Council → Assembly → Defence for patrol equipment or Royal decrees → Defence for harbour backup. Find Elin, Tal and Leda in Council. In April ask Leda about the last bus. Return in October to see what happened. July brings a community transport decision. Orders, family and political audiences are separate.

## National development

Open **Council → National development** to compare the university, foundry and freight siding. Check the winter estimate before approving work. The engineering lab appears only after a January campus has opened in July. Treasury shows how to qualify for prosperity. Earlier reigns retain their own economic rules.

The national briefing now carries dispatches from Karsin and Mera. Their messages change after negotiations, mobilisation, resupply and a ceasefire. The developer guide includes a rules table check and a single active backlog.

## Starting a reign

Open **Council → Cabinet profiles**. In January, Elena has a private question about an application. Rima, Tarin and Tal each have a later invitation. Meet Tarin before discussing the survey in July. These conversations are optional. The cabinet remembers your choices and can offer political and diplomatic alternatives. See docs/architecture/CABINET.md for details and spoilers.

If Godot’s embedded game looks tiny, run the project in a separate game window. F11 toggles fullscreen there. The editor’s debugger and toolbar can otherwise leave very little space for the game.

Choose **Briefing** to read the national outlook. Click any map pin for its district report. In **Council**, hear the cabinet or select **Royal decrees** or **Assembly** and then a portfolio. Open a file to read the background. Choose **Read cost and terms** when ready. Close votes may qualify for a public hearing. See docs/architecture/BRIEFING.md for the rules and assumptions.

In January open Council and choose **A committee afternoon**. Return to the Council before closing each season. In April, meet the foreign minister about neighbouring Karsin. July decides whether a dispute over survey rights can be settled peacefully. In October the cabinet may need to manage a war or a blockade at home.

The Treasury tracks the peacetime growth target. The Gazette remembers political agreements. The December review combines the economy, foreign affairs and confidence vote. This release still covers one year. For exact outcome rules see docs/architecture/STATE_COUNCIL.md, which contains spoilers.

The 39 proposals appear as circumstances change. Check the Cavo manifest, release the transformer and fund Venn early enough to finish both construction quarters. The maternity wing can then go to a vote. Elin helps during the February emergency. The autumn council offers a decision on Assembly security. You can continue a 0.3.3, 0.3.2, 0.3.1, 0.3.0, 0.2.9, 0.2.8, 0.2.7, 0.2.6, 0.2.5, 0.2.4 or 0.2.3 save without overwriting it. In Council meet Elena and Rima during January or April. Return in July or October for their follow-up. Treasury → National economy → Explore 19 industries shows the breakdown. To resume an old campaign use the menu entry for 0.2.2. Those worlds keep their original economics and 12 proposals. Saving uses a separate 0.3.4 slot.

## The economy

Choose Treasury, then National economy or Revenue, spending and debt. The Council offers domestic notes, a business surcharge, a reduction in energy subsidies and a household credit. Compare the impact before signing. Quarterly reports appear after the first close. The Gazette reports changes in living standards. The new slot keeps 0.2.1 saves separate. See docs/architecture/ECONOMY.md for the accounting rules, migration and model limits.

## Playing the 2050 crisis

Join Elin in the kitchen the morning after the funeral, sign the proclamation, resolve the dispute over the freight slip and hear the prime minister. Gold names offer hover definitions. The Codex is always available during the story. On the map choose a district, read the district report, then choose an institution and portfolio. The hospital and quay also have optional calls in winter. A check identifies a district with an enacted measure. The Council shows open proposals. Use the law register and Gazette to review previous decisions. A royal seal or successful vote enacts a measure immediately. Close the quarter to run monthly accounts. Answer urgent calls in February and August to resume the clock. Treasury shows forecasts and cash history. The Gazette explains political divisions. Review the final confidence vote in December.

Save at the board between audiences. The manual slot is independent of Resume autosave. Starting a new reign replaces the autosave. Autosaves record the start of each audience and the close of each quarter. A resumed scene starts from its first line. Previous 2050 games can be imported from the original desktop user data folder. Old 2027 games use their original slot. Restart to return from that game to 2050. Back up any desktop saves before testing. To explore paths in a debug build use F8 at the board. Changes affect the active game and can be saved. Esc returns to the map.

## Development

Start with AGENTS.md and docs/development/CURRENT_STATE.md. The 2050 scenario supersedes the old calendar and constitutional scope for new games. Historical docs and the original 2027 prototype are retained as references. Run tools/test.sh or tools/test.ps1. No remote is configured.

The bundled MIT InkGD runtime is from ephread/inkgd Godot 4 branch fea9098ee18d6cdbe9a5e25f8f0296bcdf0fd96a. See addons/inkgd/LICENSE. The optional Mono files are omitted. Do not enable the editor plugin. When exporting include JSON data under content/ and content/v022/ as well as the Ink runtime resources. Desktop export has not been verified.

For writers, edit content/reign.ink. Rebuild with Node and npm using the command below from this directory. The compiler is only needed after editing the story.

    npx --yes --package=inkjs@2.4.0 inkjs-compiler -o content/reign.json content/reign.ink

See docs/architecture/CRISIS.md for the state model and balancing tables.
