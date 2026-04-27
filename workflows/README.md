# Workflows

Each n8n workflow is exported here as its own JSON file. Naming convention: `NN-name.json` where `NN` is a two-digit ordinal.

## Why JSON in git?

The workflows ARE the system. If they live only inside n8n's database, then n8n's database becomes a single point of failure and the system is no longer portable. Exporting them as JSON files in git means:

- The system can be rebuilt from this repo on any host (the `runbooks/bring-up-from-zero.md` migration depends on this)
- Code review is possible
- Diff-able history of how a capability evolved
- A new tool that imports n8n JSON (Activepieces, etc.) makes the migration much cheaper

## Export procedure

1. In n8n editor, open the workflow
2. Settings (gear icon top-right) → **Download** → save the JSON
3. Move/rename it to `workflows/NN-name.json` matching this repo's convention
4. Commit

## Planned workflows

| File | Phase | Description |
|---|---|---|
| `01-notion-tasks-pull.json` | 01 | Poll Notion Tasks DB → upsert into `tasks` |
| `02-notion-tasks-push.json` | 01 | Postgres trigger → upsert into Notion |
| `03-calendar-import.json` | 02 | Both Gmail accounts → `events` |
| `04-gmail-triage.json` | 02 | Classify + extract action items |
| `05-notion-meetings.json` | 02 | Poll AI Meeting Notes DB → extract |
| `06-pocket-ingestion.json` | 02 | Cron → Claude API w/ Pocket MCP → `meetings` + `tasks` |
| `07-whatsapp-webhook.json` | 03 | Inbound webhook + signature verification |
| `08-whatsapp-router.json` | 03 | Intent classifier + dispatch |
| `09-morning-briefing.json` | 04 | 07:00 cron |
| `10-meeting-followup.json` | 04 | T+15 cron |
| `11-evening-review.json` | 04 | 18:00 cron |
| `12-weekly-review.json` | 04 | Sunday 17:00 cron |
| `13-pg-dump-backup.json` | 05 | Daily backup → Backblaze B2 |
