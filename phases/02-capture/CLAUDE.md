# Phase 02 — Capture

**Outcome:** Calendar events, emails, Notion meeting notes, and Pocket recordings are all flowing into Postgres automatically. Action items are being extracted from each captured artifact and landing in the `tasks` table.

**Dates:** 2026-05-11 → 2026-05-17

## Definition of done

- [ ] Calendar for next 14 days mirrored into `events` (both `YOUR_PRIMARY_ACCOUNT@gmail.com` and `YOUR_SECONDARY_ACCOUNT@gmail.com`); daily plan page in Notion auto-populates
- [ ] At least 5 emails correctly classified end-to-end (`action` / `FYI` / `noise`); spot-check the action items
- [ ] At least 2 Notion meeting notes have produced action items in `tasks` automatically
- [ ] Pocket recordings ingested into `meetings` automatically; action items appear in `tasks` with venture tags
- [ ] Every extraction call logged to the `extractions` audit table with prompt, model, cost, output

## Risk

Extraction quality. The prompt will need 2–3 iterations to stop over-extracting noise. Budget half a day for prompt tuning.

## Tasks (outline)

- `01-calendar-import.md` — both Gmail accounts, default venture tag rule
- `02-gmail-triage.md` — classifier prompt + action extraction
- `03-notion-meetings.md` — poll the AI Meeting Notes DB
- `04-pocket-ingestion.md` — call Claude API with Pocket MCP, on cron
- `05-extractions-audit.md` — instrument every LLM call
