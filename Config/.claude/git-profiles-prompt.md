# Git Multi-Profile Push Rules

This machine has extra GitHub profiles (musa, musathedev, malik) on top of the normal default account. Before any commit/push, check `~/.claude/git-profiles.md` (quick reference) and `~/.claude/MultipleGitAccounts.md` (full guide) for how to handle "push to musa" / "push to dev musa" / "push to musathedev" / "push to malik" requests.

**Pre-commit rule:** Before staging or committing anything, establish which profile the commit should be authored as. If the user has not named a profile, ask before committing. Never assume the default profile on a repo that belongs to a musa, musathedev, or malik account.

If no profile is named and the repo is the user's normal default repo, change nothing and push normally to the existing default account.
