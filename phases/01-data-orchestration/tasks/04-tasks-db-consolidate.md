---
id: 01-04
title: Consolidate Notion Tasks DB
status: done
prereqs: []
unblocks: [01-05]
---

# 04 — Consolidate Notion Tasks DB

**Goal:** Single canonical Tasks DB chosen and connected to the sync workflow.

## Outcome

- Canonical Tasks DB: `0129615182b44045950fe3c1186927e5`
- Canonical Projects DB: `ae0d1a11c7c64626a99466851bd54929`
- Structure: Projects → Tasks → Sub-tasks (self-relation)
- Both DBs connected to `system-prod` Notion integration
- Migration 001 applied to add projects table + extend tasks with project_id, parent_task_id, priority, assignee, tags, summary
