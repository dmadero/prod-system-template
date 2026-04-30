---
id: 01-02
title: Deploy n8n via Coolify
status: pending
prereqs: [01-01]
unblocks: [01-05]
---

# 02 — Deploy n8n

**Goal:** n8n is running on the VPS, reachable at `https://n8n.YOUR_DOMAIN.tld` (via Cloudflare Tunnel + Access), backed by the Supabase Postgres instance.

**Time estimate:** 15–20 min.

## Steps

1. In Coolify → `productivity-system` project → **New Resource** → **Service** → search for **n8n**.
2. Select the n8n template.
3. Set environment variables:
   - `N8N_HOST` = `n8n.YOUR_DOMAIN.tld`
   - `N8N_PROTOCOL` = `https`
   - `WEBHOOK_URL` = `https://n8n.YOUR_DOMAIN.tld`
   - `DB_TYPE` = `postgresdb`
   - `DB_POSTGRESDB_HOST` = internal Postgres hostname (from task 01)
   - `DB_POSTGRESDB_PORT` = `5432`
   - `DB_POSTGRESDB_DATABASE` = `n8n` (create this DB first — see step 3a)
   - `DB_POSTGRESDB_USER` = `postgres`
   - `DB_POSTGRESDB_PASSWORD` = the Supabase POSTGRES_PASSWORD
   - `N8N_ENCRYPTION_KEY` = generate with `openssl rand -base64 32`
   - `GOOGLE_OAUTH_CLIENT_ID` = from Phase 00 task 05
   - `GOOGLE_OAUTH_CLIENT_SECRET` = from Phase 00 task 05
4. **3a — Create n8n database in Postgres** before deploying n8n:
   ```sql
   -- Run in Supabase Studio SQL editor
   CREATE DATABASE n8n;
   ```
5. Set the domain to `n8n.YOUR_DOMAIN.tld`. Deploy.
6. Open `https://n8n.YOUR_DOMAIN.tld` — create the owner account.

## Verify

- [ ] `https://n8n.YOUR_DOMAIN.tld` loads n8n editor (behind Cloudflare Access)
- [ ] Create a simple "Manual trigger → Set node" workflow and execute it successfully
- [ ] n8n shows Postgres as the database backend (check Settings → About)

## Notes

- **Why Postgres backend for n8n:** the default SQLite backend is fine for testing but loses data if the container restarts unexpectedly. Postgres is durable and lets us query n8n's execution history directly if needed.
- **N8N_ENCRYPTION_KEY:** used to encrypt credentials stored in n8n's DB. Save it — if lost, all saved credentials are unrecoverable.
