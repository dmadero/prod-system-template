# Phase 01 — Data orchestration

**Outcome:** Self-hosted Supabase and n8n are running on the Hetzner VPS via Coolify. Schema v1 is applied. Notion ↔ Postgres bidirectional sync for tasks is working. The system is ready to start ingesting capture sources in Phase 02.

**Dates:** 2026-05-04 → 2026-05-10

## Definition of done

- [ ] Supabase Studio reachable at `db.YOUR_DOMAIN.tld` (via Cloudflare Tunnel + Access)
- [ ] All seven core tables exist (run `db/schema_v1.sql`)
- [ ] n8n editor reachable at `n8n.YOUR_DOMAIN.tld` (via Cloudflare Tunnel + Access); "hello world" workflow runs successfully
- [ ] Canonical Notion Tasks DB chosen (resolves the open question); older Tasks DBs renamed `[ARCHIVED]`
- [ ] Adding a task in Notion appears in `tasks` within 5 min
- [ ] Updating a task's status in Postgres appears in Notion within 30 sec
- [ ] Both Notion-sync workflow JSONs committed to `workflows/`

## Risk

Two-way sync conflict resolution. Mitigation: if it's flaky after 2 days of trying, fall back to Notion-as-truth for tasks for the MVP and revisit during Phase 05 hardening. Don't lose the week to it.

## Tasks

To be created when entering this phase. Likely shape:

- `01-supabase-deploy.md` — deploy self-hosted Supabase via Coolify template
- `02-n8n-deploy.md` — deploy n8n with Postgres backing
- `03-schema-v1.md` — apply `db/schema_v1.sql`
- `04-tasks-db-consolidate.md` — pick canonical Notion Tasks DB; archive others
- `05-notion-postgres-sync.md` — build the bidirectional sync workflows
