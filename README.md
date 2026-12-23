# Hope for a Future • 0.3.6

[Private GitHub setup](SETUP_GITHUB.md) · [Agent workflow](CONTRIBUTING.md) · [Rules](GAME_RULES_AND_ENGINE.md) · [State index](docs/simulation/VARIABLE_REGISTRY.md) · [Story timeline](docs/narrative/STORY_TIMELINE.md) · [Work queue](docs/development/BACKLOG.md)

For a new agent, assign one issue, choose a separate checkout from develop and read AGENTS.md before editing. The game ships precompiled. Authoring and release tools are optional for players.

**0.3.6** · Begin a reign, rule on access to Kes, then follow the paperwork through July and October. Assembly → View enacted laws includes every successful bill. The reserve target is 1,500M. New 032 spending that worsens a forecast under 900M is refused. Resume latest uses three checkpoints. Earlier 0.3.x saves are in the picker. Use 1–9 on visible replies, Enter for a single reply, arrows for conversation cards, G for the glossary, Esc for menu confirmation.

**Resuming development?** Start with [AGENTS.md](AGENTS.md), [current state](docs/development/CURRENT_STATE.md) and [the handoff](docs/development/HANDOFF.md). [Game rules and engine](GAME_RULES_AND_ENGINE.md) explains all active systems and contains spoilers.

Extract to a fresh directory. Import project.godot in Godot 4.8 standard, let the editor finish importing, then press F5. Choose Begin a reign. All play is offline. The Ink source has already been compiled.

## The first year

Start a fresh reign for the full story. The palace switchboard connects you to Kes before the oath. A Crown lease, a training programme and a defence runway share the airfield. The December review records your choices and possible business for 2051. The simulation currently ends in December 2050.

- The map opens district reports. Use Council for audiences, royal decrees and Assembly bills. Look there for a January deadline. The home screen keeps the proposal list off the map.
- Read the arguments on each proposal. The signing paper separates the price from the quarter-end forecast. Assembly bills need 106 votes. Royal authority refills every quarter.
- Treasury shows the current forecast, the reserve margin and signed payments still due this year. National economy separates living costs, output and jobs, and trade and power. The central bank’s foreign currency cannot pay for a Crown project.
- During conversations, point at the underlined teal terms. Use the Codex for background. Arrows advance longer scenes. The top corner tools on the map open the Codex, save and menu.
- F11 switches between fullscreen and windowed play in a separate window. Sound can be muted on the main menu. F8 opens the inspector in debug builds only.

## Saves and launch

Extract the Windows folder and keep Hope.exe beside Hope.pck. The build is unsigned. The game offers 0.3.x imports and writes hope036.json plus three rotating checkpoints. Starting a new reign will eventually replace all three checkpoints. Returning to an audience starts at its first line. The 2027 and 0.2.x launch options have been retired. No old file is deleted. Use a new reign to see the airfield story from the beginning.

## Development

Start with AGENTS.md and docs/development/CURRENT_STATE.md. The 2050 scenario supersedes the old calendar and constitutional scope for new games. Historical docs and the original 2027 prototype are retained as references. Run tools/test.sh or tools/test.ps1. Check git remote -v for this checkout’s publication state.

The bundled MIT InkGD runtime is from ephread/inkgd Godot 4 branch fea9098ee18d6cdbe9a5e25f8f0296bcdf0fd96a. See addons/inkgd/LICENSE. The optional Mono files are omitted. Do not enable the editor plugin. When exporting include JSON data under content/ and content/v022/ as well as the Ink runtime resources. Desktop export has not been verified.

For writers, edit content/reign.ink. Rebuild with Node and npm using the command below from this directory. The compiler is only needed after editing the story.

    npx --yes --package=inkjs@2.4.0 inkjs-compiler -o content/reign.json content/reign.ink

See docs/architecture/CRISIS.md for the state model and balancing tables.
