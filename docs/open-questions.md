# Open questions

Questions still pending. Each has a proposed answer and a target resolution phase. When resolved, move the entry to `decisions.md` and remove it here.

---

## Tasks DB consolidation

Daniel has several Tasks DBs in his Notion workspace from previous setups (`0533d342-9214-4593-b4c8-af29c6476e70` is the most recent; older ones at `45c283dd-…`, `01296151-…`, `0eb50cb0-…`, `91155a80-…`, `f059e8d1-…`).

**Proposed answer:** Designate `0533d342-…` as canonical. Migrate any open tasks from the older DBs into it. Rename the older ones to `[ARCHIVED] Tasks <date>` and turn off any automations/integrations pointing at them. Wire the bidirectional Notion ↔ Postgres sync against this single canonical DB.

**Resolve in:** Phase 01 — Data orchestration (during the bidirectional sync setup).

---
