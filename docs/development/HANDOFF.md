> Historical 2027 material. For the current 2050 game see CURRENT_STATE.md and ../architecture/CRISIS.md.

# Repository handoff
Give a coding assistant this project directory or your private repository, plus the task "Implement 0.1.2 using docs/development/BACKLOG.md." AGENTS.md directs the reading and testing order. V4 is frozen in docs/vision; this handoff replaces stale status in it. No user's actual save is included.

Git history is local. After extracting, open a terminal in the project (the folder with project.godot), run git status, git log --oneline --decorate --all, and git branch. You can start from develop or a feature branch from develop. Set your own identity if needed:

    git config user.name "Your Name"
    git config user.email "Your chosen email"

When you have created an empty **private** repository under your own account and want to publish there (not required to play), add its actual URL and push:

    git remote add origin YOUR_PRIVATE_REPOSITORY_URL
    git push -u origin main
    git push -u origin develop
    git push origin --tags

An existing remote or non-empty repository should be inspected before pushing; never force-push by default. The supplied history is local and uses project development identity for its initial commits. Keep the original 0.1.0 build and your save backup. Commit tested small increments and update the roadmap and current state. If a future assistant proposes a new implementation from scratch, point it at the actual source and tests instead.
