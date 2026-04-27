---
id: 00-06
title: Repo scaffold + push to private GitHub
status: in-progress
prereqs: []
unblocks: []
---

# 06 — Repo scaffold + push to GitHub

**Goal:** This repo exists as a private GitHub (or Codeberg) repo and is set up for Daniel to clone on the Mac and use with Claude Code.

**Time estimate:** 10–15 min.

## Status

- Local scaffold: **done** (created on 2026-04-27 in `/Users/dm/Documents/Claude/Projects/Productivity tools/productivity-system/`)
- Push to remote: **pending**

## Steps

1. Open Terminal on the Mac:
   ```bash
   cd "/Users/dm/Documents/Claude/Projects/Productivity tools/productivity-system"
   ```
2. Initialize git and make the first commit:
   ```bash
   git init -b main
   git add .
   git commit -m "Initial scaffold"
   ```
3. Create the remote repo. Two options:

   **Option A — GitHub (recommended if you have a personal GitHub).**
   ```bash
   # if you have GitHub CLI installed:
   gh repo create productivity-system --private --source=. --remote=origin --push

   # otherwise: create the repo manually at https://github.com/new (private, no README/license),
   # then:
   git remote add origin git@github.com:<your-username>/productivity-system.git
   git push -u origin main
   ```

   **Option B — Codeberg (open-source-friendly, EU-hosted, free private repos).**
   ```bash
   # create the repo at https://codeberg.org/repo/create (private), then:
   git remote add origin git@codeberg.org:<your-username>/productivity-system.git
   git push -u origin main
   ```
4. Confirm the push worked: visit the repo URL in a browser; you should see all the folders.

## Verify

- [ ] `git remote -v` shows the remote
- [ ] `git status` shows clean working tree
- [ ] Repo is reachable in the browser
- [ ] Repo is **private** (double-check this)

## Open in Claude Code

After the push:

```bash
cd "/Users/dm/Documents/Claude/Projects/Productivity tools/productivity-system"
claude
```

Claude Code will pick up the root `CLAUDE.md` automatically. Try `/start-task 02-hetzner-vps` to confirm the slash command works.

## Notes

- **Why private:** the repo will eventually contain references to phone numbers, secret names, and internal venture identifiers. Even though no actual secrets are stored here (they're in Coolify), keeping it private is the safer default.
- **Recommended pre-commit hook:** add `gitleaks` to the pre-commit chain to make sure no API keys ever sneak into a commit. Optional for now, recommended in Phase 05 hardening.
- **If you switch hosts later** (e.g., from GitHub to Codeberg), `git remote set-url origin <new>` and you're done. The repo is portable.
