---
id: 01-04
title: Consolidate Notion Tasks DB
status: pending
prereqs: []
unblocks: [01-05]
---

# 04 — Consolidate Notion Tasks DB

**Goal:** Single canonical Tasks DB chosen and connected to the sync workflow.

## Outcome

- Canonical Tasks DB: `YOUR_NOTION_DB_UUID`
- Canonical Projects DB: `YOUR_NOTION_DB_UUID`
- Structure: Projects → Tasks → Sub-tasks (self-relation)
- Both DBs connected to `system-prod` Notion integration
- Migration 001 applied to add projects table + extend tasks with project_id, parent_task_id, priority, assignee, tags, summary
