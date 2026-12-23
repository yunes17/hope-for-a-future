# Publish the prepared private project

This checkout includes Git history. Extract the whole folder, including hidden .git. Do not use GitHub’s web file uploader. It cannot preserve commits. No password, access token or personal save belongs in the project.

On Windows install Git, GitHub CLI and Python 3. Open PowerShell beside project.godot. Use the account yunes17. The first command verifies the local package without contacting GitHub.

~~~powershell
python tools/github_setup.py
gh auth login --hostname github.com --web --git-protocol https --scopes workflow
python tools/github_setup.py --publish --issues
~~~

If already signed in, use `gh auth status` first. If workflow permissions are missing, use `gh auth refresh -h github.com -s workflow`. If the repository already exists, it must be private and empty or match both prepared branch tips. Leave README, license and .gitignore unchecked when creating it manually. Never use force push to fix a conflict.

The publisher targets only yunes17/hope-for-a-future. It sends main, develop and the tags reachable at v0.3.6, verifies the remote hashes, sets origin and optionally seeds six issues. It does not send obsolete topic branches. Run with only --issues to retry missing tickets on a published baseline. Closed ticket titles are checked too. The tool sets no permissions or branch rules.

## After the first push

1. Confirm Private visibility and main as the default branch. The first main push can run the Windows package job and consume private Actions minutes. Open Actions and check Game checks. No external release is published.
2. Grant the GitHub connection and the selected agent environment access to this repository only. GitHub visibility alone does not give every assistant write access.
3. Where supported, require a PR and the **Campaign and content** check on main and develop after its first successful run. Block force pushes and deletion. Choose reviewer counts that a solo maintainer can meet. Keep workflows read-only. Never give untrusted PR code publishing secrets.
4. Ask the next agent to read AGENTS.md, take one unassigned issue, branch from develop, test, and return a PR with handoff notes. Review the resulting diff before merging.

The v0.3.6 release tag preserves the exact game. The new infrastructure commit is above it. No fork, open-source license or broad collaborator invitation is implied.
