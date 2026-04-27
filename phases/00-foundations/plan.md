# Phase 00 — Foundations: plan

**Dates:** 2026-04-27 → 2026-05-03 (~7 days, but most steps run in <2 hours each)

## Tasks

| # | Task | Status | Notes |
|---|---|---|---|
| 01 | [Cloudflare DNS migration](tasks/01-cloudflare-dns.md) | done | Already migrated; awaiting green check + email round-trip verification |
| 02 | [Hetzner VPS provisioning](tasks/02-hetzner-vps.md) | pending | Sign up, create CX22, SSH, point DNS A records |
| 03 | [Coolify install + Cloudflare Tunnel](tasks/03-coolify-install.md) | pending | Blocked by 02 |
| 04 | [Meta Business verification](tasks/04-meta-verification.md) | pending | **Start day 1** — long-running approval |
| 05 | [Google OAuth setup](tasks/05-google-oauth.md) | pending | Both Gmail accounts |
| 06 | [Repo scaffold + push to GitHub](tasks/06-repo-scaffold.md) | in-progress | Scaffold exists; push to remote remaining |
| 07 | [Pocket setup + Claude Connector](tasks/07-pocket-setup.md) | pending | Blocked by device arrival |

## Parallelization plan

Day 1 (whenever you start the actual work):
- Submit Meta verification (Task 04) — kicks off the wait
- Provision Hetzner (Task 02) — ~20 min
- Set up Google OAuth (Task 05) — ~30 min
- Push the repo to GitHub (Task 06) — ~10 min

Day 2 (after Cloudflare green check + Hetzner is up):
- Install Coolify (Task 03) — ~45 min
- Set up Cloudflare Tunnel for n8n.suasie.co + db.suasie.co — ~30 min

Whenever Pocket arrives:
- Run Task 07 — ~20 min

Wait for Meta verification email to clear (2–5 business days). Don't block on it; it ships before Phase 03 starts.

## Definition of done

See `CLAUDE.md` in this folder.

## Risk

See `CLAUDE.md` in this folder.
