---
id: 02-01
title: Calendar import — both Gmail accounts into Postgres
status: pending
prereqs: [00-05, 01-03]
unblocks: []
---

# 01 — Calendar import

**Goal:** A Google Calendar event in either `YOUR_PRIMARY_ACCOUNT@gmail.com` or `YOUR_SECONDARY_ACCOUNT@gmail.com` lands in the `events` table within 5 minutes. Both accounts authorize via the OAuth client built in Phase 00 (`n8n-oauth`). Default venture rule: events from `@YOUR_SECONDARY_DOMAIN.com` calendar tagged `venture_b`, otherwise `personal`.

**Time estimate:** 30–45 min.

## Steps

1. **Authorize both Gmail accounts in n8n.**
   - n8n → **Credentials** → **New** → **Google Calendar OAuth2 API**
   - Client ID + Client Secret = the values from Phase 00 task 05 (in your password manager)
   - Authorize with `YOUR_PRIMARY_ACCOUNT@gmail.com` first; complete the consent flow
   - Repeat for a second credential authorized with `YOUR_SECONDARY_ACCOUNT@gmail.com`
   - Name them clearly: `gcal-primary` and `gcal-secondary`

2. **Build the workflow `calendar-to-postgres-sync`.**
   - Schedule trigger: every 5 min
   - Two parallel branches (one per account):
     - **Google Calendar** node → operation: **Get Many** (events) → time range: now – 1d to now + 14d → credential: the matching account
     - **Code (Map Events)** node → see template below
     - **Postgres** node → upsert by `(account, calendar_event_id)`

3. **Map Events Code template** (Run Once for Each Item):
   ```javascript
   const item = $input.item.json;
   const account = '<set per branch: YOUR_PRIMARY_ACCOUNT@gmail.com OR YOUR_SECONDARY_ACCOUNT@gmail.com>';
   const venture = account.endsWith('@YOUR_SECONDARY_DOMAIN.com') ? 'venture_b' : 'personal';

   const q = (v) => (v !== null && v !== undefined)
     ? `'${v.toString().replace(/'/g, "''")}'`
     : 'NULL';

   const attendees = JSON.stringify(
     (item.attendees ?? []).map(a => ({ email: a.email, response: a.responseStatus }))
   );

   const sql = `
   INSERT INTO events (calendar_event_id, account, title, starts_at, ends_at, attendees, venture, raw)
   VALUES (
     ${q(item.id)},
     ${q(account)},
     ${q(item.summary)},
     ${q(item.start?.dateTime ?? item.start?.date)},
     ${q(item.end?.dateTime ?? item.end?.date)},
     '${attendees.replace(/'/g, "''")}'::jsonb,
     ${q(venture)},
     '${JSON.stringify(item).replace(/'/g, "''")}'::jsonb
   )
   ON CONFLICT (account, calendar_event_id) DO UPDATE SET
     title = EXCLUDED.title,
     starts_at = EXCLUDED.starts_at,
     ends_at = EXCLUDED.ends_at,
     attendees = EXCLUDED.attendees,
     raw = EXCLUDED.raw,
     updated_at = now()`;

   return { json: { sql } };
   ```

4. **Postgres node:** Operation: Execute. Query: `{{ $json.sql }}`.

5. **Test.** Disable the schedule, run manually. Verify both branches succeed and rows appear in `events`. Check `account` column — should be the right address for each branch.

6. **Activate** the workflow.

7. **Export** the workflow JSON to `workflows/calendar-to-postgres-sync.json`.

## Verify

- [ ] Both calendar credentials authorized and showing as connected in n8n
- [ ] Workflow runs without errors; both branches return events
- [ ] `events` table populated; `account` column correctly distinguishes the two
- [ ] Venture defaulting works (secondary account events → `YOUR_VENTURE_B`)
- [ ] Workflow JSON committed to `workflows/`

## Notes

- **Why poll instead of push?** Google Calendar push notifications require a publicly verified webhook endpoint with a renewed channel every 7 days. Polling every 5 min is simpler, costs nothing, and fits the MVP. Switch to push notifications in Phase 05 if the latency matters.
- **Time range — why 1d back?** Catches events whose start time was edited backwards. Cheap insurance.
- **`raw` column:** stores the full Google event payload as JSONB so we can re-extract fields later (location, conference link, etc.) without needing to re-fetch.
