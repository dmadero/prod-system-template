---
id: 01-05
title: Notion → Postgres sync workflow
status: pending
prereqs: [01-03, 01-04]
unblocks: []
---

# 05 — Notion → Postgres sync

**Goal:** n8n workflow syncs Notion Projects and Tasks to Postgres every 5 minutes.

## Outcome

- Workflow: `notion-to-postgres-sync` (active, 5-min schedule)
- Two parallel branches from Schedule Trigger:
  1. Notion Projects → Map Projects (Code) → Postgres upsert
  2. Notion Tasks → Map Tasks (Code) → Postgres upsert
- Filter: `last_edited_time after one_week_ago` (both branches)
- Upsert conflict key: `notion_page_id` (UNIQUE constraint added to both tables)
- Status mapping: Not started→open, In progress→in_progress, Done→done, Archived→cancelled

## Notes

- `last_edited_time` not included in Notion simplified output — `notion_updated_at` syncs as NULL for now
- Project relation and parent task relation stored as Notion page IDs in `notion_project_id` / `notion_parent_task_id` — not yet resolved to Postgres UUIDs (Phase 05 hardening)
- n8n connected to Supabase network via compose `external: true` network config
