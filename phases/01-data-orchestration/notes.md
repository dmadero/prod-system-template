# Phase 01 — Notes

Append-only journal. Format: `YYYY-MM-DD — what changed — any gotcha`.

---

- 2026-04-28 — Tasks 04 + 05 done. Notion→Postgres sync live and active. Projects and Tasks syncing every 5 min via n8n workflow "notion-to-postgres-sync". Migration 001 applied (projects table + tasks extended). UNIQUE constraints added to both tables. SQL built in Code node to avoid n8n expression escaping issues. Initial backfill completed — all projects and tasks in Postgres.
- 2026-04-29 — Pre-Phase-02 hardening done. Container IPs no longer load-bearing: Supabase Studio bound to 127.0.0.1:8002, n8n to 127.0.0.1:8001 via Coolify compose; Cloudflare Tunnel updated to localhost:port. Workflow exported to workflows/notion-to-postgres-sync.json. Migration 002 added `source` column (default 'notion') to tasks + projects for future bidirectional sync. Reverse sync (Postgres→Notion) deferred to Phase 03 when WhatsApp begins writing to Postgres.
- 2026-04-28 — Task 03 done. schema_v1.sql applied to Supabase. All tables created including pgvector extension.
- 2026-04-28 — Task 02 done. n8n deployed via Coolify "n8n with PostgreSQL" template. Running at https://n8n.suasie.co (Cloudflare Tunnel → container 10.0.3.3:5678). Owner account created with dimadero@gmail.com. N8N_ENCRYPTION_KEY set manually in env vars.
- 2026-04-28 — Task 01 done. Supabase deployed via Coolify service template. Studio at https://db.suasie.co (Cloudflare Access + Tunnel). Studio container IP 10.0.2.9:3000 — Cloudflare tunnel points directly to container IP (not host port). Note: container IP may change on restart; make more robust in Phase 05.
