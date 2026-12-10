# Git Multi-Profile Push Rules

> READ-ONLY REFERENCE — do not edit unless the user explicitly asks.
> This file is the quick-reference index for `MultipleGitAccounts.md`.

Before every commit and push, follow these rules.

## QUICK REFERENCE — Read This First

This machine has **2 extra GitHub profiles** configured on top of the existing default global profile (untouched, used for normal manual `git push`).

**When the user says "push to [name]" — look up the name below, apply ALL settings for that profile, then commit and push. No questions needed.**

| Alias Triggers | user.name | user.email | GitHub Username | SSH Host Alias |
|---|---|---|---|---|
| musa / dev musa / devmusa | Musa March | musamarch022005@gmail.com | DevMusa001 | github-devmusa |
| musathedev / MusaTheDev001 | Kiro Workspace | kiroworkspace001@gmail.com | MusaTheDev001 | github-musathedev |

**Default / unnamed push:** leave remote and git config exactly as they already are on the machine (the global profile). Never switch to musa or musathedev unless the user explicitly names one.

**Remote URL pattern:** `git@<SSH Host Alias>:<GitHub Username>/<repo>.git`
**Repo name:** always infer from the current working directory if not explicitly stated.

---

## Required Steps Before a Profile-Targeted Commit + Push

1. Run `git remote -v` to check the current remote URL.
2. Save the current remote URL and `user.name`/`user.email` (so they can be restored after).
3. Set the remote URL to match the target profile's SSH alias.
4. Set `git config user.name` for that profile.
5. Set `git config user.email` for that profile.
6. Stage, commit, push.
7. Restore the remote URL and git config back to what they were in step 2, so a plain manual `git push` afterward still goes to the global default account.

## Per-Profile Commands

### Musa (github-devmusa)
```bash
git remote set-url origin git@github-devmusa:DevMusa001/<repo>.git
git config user.name "Musa March"
git config user.email "musamarch022005@gmail.com"
```

### MusaTheDev (github-musathedev)
```bash
git remote set-url origin git@github-musathedev:MusaTheDev001/<repo>.git
git config user.name "Kiro Workspace"
git config user.email "kiroworkspace001@gmail.com"
```

## Pre-Commit Profile Check (Required)

Before staging or committing anything, the profile to commit as must be established:

1. If the user has named a profile in this session ("push to musathedev", "commit as musa", etc.) — use that profile for all commits in this session.
2. If NO profile has been named, ask the user: "Which profile should this commit be authored as — default, musa, or musathedev?" before staging anything.
3. Never assume the default profile for a repo that belongs to another account (e.g. a MusaTheDev001 or DevMusa001 repo).
4. Once a profile is established for a session, apply it consistently to all commits without asking again.

## Key Rules

- NEVER push to musa or musathedev without first setting the correct remote URL and git config for that profile.
- Git config `user.name`/`user.email` only labels the commit — the SSH alias in the remote URL is what determines which GitHub account receives the push.
- After a profile-targeted push, restore the remote URL and git config to the prior (default/global) state so manual pushes by the user are unaffected.
- Always infer the repo name from the current directory if not explicitly provided.
- If the user says "push to musa", "push to dev musa", "push to musathedev", or "push to MusaTheDev001" — apply the matching profile above automatically.
- The user's normal/default `git push` (no profile named) must never be redirected — leave the existing global remote and identity exactly as-is.

See `MultipleGitAccounts.md` for full setup details, SSH key locations, and troubleshooting.
