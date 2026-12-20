# The Narrows — Crown & Kingdom

**0.1.1.1 | Godot 4.8 | Narrative opening preview**

A native, offline, authored political strategy RPG. Govern Varenna as its newly acceded king.

## Launch
1. Extract the full project folder, including hidden .git if preserving history.
2. In Godot 4.8 standard, import project.godot.
3. Wait for import, then press F5.

Select **Begin a reign** to play the new opening: the palace, the proclamation, a conversation with Ren, optional memories, Elin, Tal, and the oath. Choose the king’s name in the story. You can leave personal memories unexplored and revisit choices before entering the Royal Desk. Once there, draft and review decisions, then sign to close Q1. Save manually at the desk; the prologue itself does not have a save checkpoint. The original schema-1 save slot remains valid, including 0.1.0 and 0.1.1 saves. Continue from save does not restart the prologue. The package includes no player saves.

## Developers
Start with AGENTS.md, docs/development/CURRENT_STATE.md and docs/development/BACKLOG.md. The frozen V4 vision is in docs/vision/NARROWS_MASTER_V4.md. Do not use V4's old status or release numbering to overwrite present work.

Run from the project directory:

    godot --headless --import
    godot --headless --script tests/foundation.gd
    godot --headless --script tests/prologue.gd
    godot --headless --script tests/run.gd

Or use tools/test.sh (Linux/macOS) or tools/test.ps1 on Windows. See docs/development/TEST_PLAN.md. No network, API key or paid assets required.

## Git workflow
The supplied directory is a real local repository with the original prototype tagged v0.1.0 and the foundation tagged v0.1.1, and narrative opening tagged v0.1.1.1. No remote or account is configured by us. Check with git status and git log --oneline --decorate --all. Use develop for the next increment, or create a feature branch from it. Keep main as the last internally verified build.

If a private GitHub repository is desired, create an empty private repository in your own account, configure your Git identity, add its URL as origin, then push main, develop and tags. Do not commit user:// saves, .godot or credentials. See docs/development/HANDOFF.md.

## Current scope
0.1.1.1 replaces the forced interview with a compact authored scene graph. It uses the existing economic and political simulation, not a new engine or runtime AI. The complete eight-scene prologue and relationship system remain future work. Next: a meaningful second quarter in 0.1.2/0.1.3.
