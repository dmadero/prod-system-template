# Open questions

Questions still pending. Each has a proposed answer and a target resolution phase. When resolved, move the entry to `decisions.md` and remove it here.

---

## Tasks DB consolidation

You may have several Tasks DBs in your Notion workspace from previous setups (`YOUR_NOTION_DB_UUID` is the most recent; older ones at `YOUR_NOTION_DB_UUID`, `YOUR_NOTION_DB_UUID`, `YOUR_NOTION_DB_UUID`, `YOUR_NOTION_DB_UUID`, `YOUR_NOTION_DB_UUID`).

**Proposed answer:** Designate `YOUR_NOTION_DB_UUID` as canonical. Migrate any open tasks from the older DBs into it. Rename the older ones to `[ARCHIVED] Tasks <date>` and turn off any automations/integrations pointing at them. Wire the bidirectional Notion ↔ Postgres sync against this single canonical DB.

**Resolve in:** Phase 01 — Data orchestration (during the bidirectional sync setup).

---
