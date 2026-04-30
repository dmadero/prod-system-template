# Runbook — Bring up from zero on new hardware

**Goal:** Stand up a fresh productivity-system on a new host (clean Hetzner VPS, a Mac mini at home, etc.) using only this repo and the most recent backup. Target: under 4 hours from `git clone` to "the morning briefing arrives".

**Status:** Stub. Filled in during Phase 05 hardening.

## Outline

1. **Provision the host.** New VPS or Mac mini with Ubuntu/macOS. Add SSH key. (See `phases/00-foundations/tasks/02-hetzner-vps.md` for the Hetzner-specific steps.)
2. **DNS swap.** In Cloudflare, update A records to point at the new host's IP (or update the Cloudflare Tunnel target).
3. **Install Coolify.** Single-line installer. (See `phases/00-foundations/tasks/03-coolify-install.md`.)
4. **Restore Postgres.**
   ```bash
   # On the new host:
   pg_restore -d $DATABASE_URL /path/to/latest.dump
   ```
   The most recent dump lives in Backblaze B2 (see `runbooks/restore-from-backup.md`).
5. **Re-deploy Supabase + n8n** via Coolify, pointing at the restored Postgres.
6. **Re-import workflows.** `for f in workflows/*.json; do n8n import:workflow --input=$f; done` (or via the n8n UI).
7. **Re-populate Coolify Vault** with all secret values from a separate secrets snapshot (kept encrypted with `age`, NOT in this repo).
8. **Smoke tests.**
   - Fire a test WhatsApp message; confirm the loop completes
   - Fire a manual `briefing` trigger; confirm it lands
   - Confirm Cloudflare Tunnel for `n8n.YOUR_DOMAIN.tld` and `db.YOUR_DOMAIN.tld` is working
9. **Decommission old host.**

## Verification checklist

- [ ] Smoke tests above all pass
- [ ] No data discrepancies vs the last backup (spot check `tasks` count, recent `events`)
- [ ] All four cron workflows fired on schedule for one full day
- [ ] DNS propagation verified (`dig` from external resolver)

## Notes for future-you

- Keep this runbook short. If a step takes more than a paragraph, it belongs in its own task or sub-runbook with a link from here.
- Test this runbook at least once a quarter. If it hasn't been tested, it doesn't work.
