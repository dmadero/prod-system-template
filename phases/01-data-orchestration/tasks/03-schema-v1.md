---
id: 01-03
title: Apply schema_v1.sql to Supabase
status: pending
prereqs: [01-01]
unblocks: [01-05]
---

# 03 — Apply schema v1

**Goal:** All core tables exist in Supabase Postgres.

## Steps

1. Open https://db.YOUR_DOMAIN.tld → SQL Editor → New query
2. Paste contents of `db/schema_v1.sql`
3. Run

## Verify

- [x] All tables created: tasks, meetings, messages, events, contacts, decisions, documents, extractions, events_log, whatsapp_users
- [x] pgvector extension installed successfully

## Notes

- Schema is idempotent — safe to re-run at any time.
