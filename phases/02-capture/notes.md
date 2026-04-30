# Phase 02 — Notes

Append-only journal. Format: `YYYY-MM-DD — what changed — any gotcha`.

---

- 2026-04-29 — Pre-Phase-02 hardening (Tasks A/B/C) done. Container ports bound to 127.0.0.1 (n8n:8001, Supabase Studio:8002); Cloudflare Tunnel updated to localhost:port. Workflow exported to workflows/. Migration 002 added `source` column for future bidirectional sync.
- 2026-04-29 — n8n SERVICE_URL_N8N was locked in Coolify; hardcoded `N8N_HOST=n8n.suasie.co`, `N8N_EDITOR_BASE_URL=https://n8n.suasie.co`, `WEBHOOK_URL=https://n8n.suasie.co` in compose to fix OAuth redirect URI (was falling back to sslip.io).
- 2026-04-29 — Task 02-01 in progress. Both Google Calendar OAuth credentials authorized (gcal-dimadero, gcal-almaivf). Workflow `calendar-to-postgres-sync` built with two parallel branches → single shared pg-upsert-events Postgres node. Initial test: 18 events for dimadero, 4 for alma. Workflow not yet activated; not yet exported. Alma IVF Workspace OAuth required hardcoding env vars (admin app whitelisting deferred).
- 2026-04-29 — Migration 003 applied. Added `parent_project_id` (uuid FK) + `notion_parent_project_id` (text) to projects to mirror Notion's "Main Project" relation. Map Projects code node updated to extract `property_main_project[0]`. Sub-projects derivable via reverse lookup.
- 2026-04-29 — Task 02-01 done. Workflow `calendar-to-postgres-sync` activated and exported to `workflows/`. Two branches (gcal-retrieve-dimadero, gcal-retrieve-alma) → per-account map nodes → shared `pg-upsert-events` Postgres node, polling every 5 min. Gotcha: n8n omits default values from JSON exports — `minutesInterval: 5` doesn't serialize because it's the default; verify cadence via Executions tab, not the JSON.
