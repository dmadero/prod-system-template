---
id: 01-01
title: Deploy self-hosted Supabase via Coolify
status: pending
prereqs: [00-03]
unblocks: [01-02, 01-03]
---

# 01 — Deploy self-hosted Supabase

**Goal:** Supabase Studio is reachable at `https://db.YOUR_DOMAIN.tld` (via Cloudflare Tunnel + Access). Postgres is running and ready to accept connections from n8n.

**Time estimate:** 20–30 min.

## Steps

1. In Coolify → **Projects** → **New Project** → name it `productivity-system`.
2. Inside the project → **New Resource** → **Service** → search for **Supabase**.
3. Select the Supabase template. Coolify will pre-populate a Docker Compose stack.
4. Set the following environment variables before deploying:
   - `POSTGRES_PASSWORD` — generate a strong password (e.g. `openssl rand -base64 32`)
   - `JWT_SECRET` — generate another strong secret (e.g. `openssl rand -base64 32`)
   - `ANON_KEY` and `SERVICE_ROLE_KEY` — Supabase requires JWTs signed with the JWT_SECRET; use the Supabase self-hosting key generator at https://supabase.com/docs/guides/self-hosting#generate-api-keys
   - `SITE_URL` — `https://db.YOUR_DOMAIN.tld`
5. Set the **domain** for Supabase Studio to `db.YOUR_DOMAIN.tld`. Coolify will configure Traefik routing.
6. Deploy. Takes ~3–5 min for all containers to start.
7. Open `https://db.YOUR_DOMAIN.tld` — log in with the default credentials (email: `supabase@supabase.io`, password: the `DASHBOARD_PASSWORD` env var, or whatever Coolify's template sets).
8. Change the dashboard password immediately after first login.

## Verify

- [ ] `https://db.YOUR_DOMAIN.tld` loads Supabase Studio (behind Cloudflare Access)
- [ ] Can connect to Postgres from within the VPS: `psql postgresql://postgres:<POSTGRES_PASSWORD>@localhost:5432/postgres`
- [ ] Note the internal Postgres connection string for n8n: `postgresql://postgres:<password>@<supabase-db-container-name>:5432/postgres`

## Notes

- **Why Supabase and not bare Postgres:** Supabase gives us Studio (a nice DB UI) + PostgREST (auto REST API) + realtime subscriptions — all useful later. The Postgres instance is standard and can be connected to directly by n8n.
- **Internal connection string:** n8n will connect to Postgres via Docker's internal network, not via the public URL. The hostname will be the Supabase DB container name (check with `docker ps` after deploy).
- **Save in password manager:** POSTGRES_PASSWORD, JWT_SECRET, ANON_KEY, SERVICE_ROLE_KEY, DASHBOARD_PASSWORD.
