# The Narrows — Crown & Kingdom

**0.1.1 | Godot 4.8 | Development foundation**

A native, offline, authored political strategy RPG. Govern Varenna as its newly acceded king.

## Launch
1. Extract the full project folder, including hidden .git if preserving history.
2. In Godot 4.8 standard, import project.godot.
3. Wait for import, then press F5.

The first-quarter experience is unchanged from 0.1.0. Choose a name, play the memories or skip to the address, meet the cabinet, draft decisions and review. Signing closes Q1 for this build. Save manually before leaving. It still uses the original schema-1 local save slot; valid 0.1.0 desktop saves can be loaded. The package includes no player saves.

## Developers
Start with AGENTS.md, docs/development/CURRENT_STATE.md and docs/development/BACKLOG.md. The frozen V4 vision is in docs/vision/NARROWS_MASTER_V4.md. Do not use V4's old status or release numbering to overwrite present work.

Run from the project directory:

    godot --headless --import
    godot --headless --script tests/foundation.gd
    godot --headless --script tests/run.gd

Or use tools/test.sh (Linux/macOS) or tools/test.ps1 on Windows. See docs/development/TEST_PLAN.md. No network, API key or paid assets required.

## Git workflow
The supplied directory is a real local repository with the original prototype tagged v0.1.0 and the foundation tagged v0.1.1. No remote or account is configured by us. Check with git status and git log --oneline --decorate --all. Use develop for the next increment, or create a feature branch from it. Keep main as the last internally verified build.

If a private GitHub repository is desired, create an empty private repository in your own account, configure your Git identity, add its URL as origin, then push main, develop and tags. Do not commit user:// saves, .godot or credentials. See docs/development/HANDOFF.md.

## Current scope
0.1.1 separates and verifies the engine and makes damaged saves fail cleanly. It does not add continuous quarters, a deep economy, or the new prologue yet. Goal: get a meaningful second quarter working in 0.1.2/0.1.3.
