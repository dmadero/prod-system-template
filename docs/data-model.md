# Data model (v1)

All tables live in the sovereign Postgres (self-hosted Supabase). Notion mirrors a subset for display; Postgres is the system of record.

The DDL is in `db/schema_v1.sql`. This file describes what each table is for and how they relate.

## Common columns

Every table has:
- `id` (uuid, primary key, default `gen_random_uuid()`)
- `created_at` (timestamptz, default `now()`)
- `updated_at` (timestamptz, default `now()`, updated via trigger)
- `source_ref` (jsonb, optional) — pointer back to the captured artifact (e.g., `{"kind": "notion_meeting_note", "id": "..."}`)

## Tables

### `tasks`
The canonical to-do list. Notion mirrors this for visibility.

- `title` (text)
- `status` (text — `open` / `in_progress` / `done` / `cancelled`)
- `due_at` (timestamptz, nullable)
- `venture` (text — `venture_a` / `venture_b` / `personal` — replace with your own venture tags)
- `source_kind` (text — what produced this task: `meeting` / `email` / `whatsapp` / `manual`)
- `notion_page_id` (text, nullable) — if mirrored to Notion
- `completed_at` (timestamptz, nullable)

### `meetings`
One row per meeting (real-time or recorded). Action items extracted from a meeting link back via `source_ref` on `tasks`.

- `title` (text)
- `started_at` / `ended_at` (timestamptz)
- `attendees` (jsonb — array of `{name, email?}`)
- `transcript_url` (text, nullable)
- `summary` (text, nullable)
- `action_items_extracted_at` (timestamptz, nullable) — null = pending extraction
- `venture` (text)

### `messages`
Inbound + outbound WhatsApp + email messages, plus any other comms surface added later.

- `channel` (text — `whatsapp` / `email` / `telegram`)
- `direction` (text — `inbound` / `outbound`)
- `sender` (text)
- `body` (text)
- `audio_url` (text, nullable)
- `processed_at` (timestamptz, nullable)
- `intent` (text, nullable — output of intent classifier: `add_task` / `query_tasks` / etc.)
- `related_task_id` (uuid, nullable, foreign key)

### `events`
Calendar events imported from Google Calendar. One row per event.

- `calendar_event_id` (text, unique, with `account` to disambiguate)
- `account` (text — which calendar: `YOUR_PRIMARY_ACCOUNT@gmail.com` or `YOUR_SECONDARY_ACCOUNT@gmail.com`)
- `title` (text)
- `starts_at` / `ends_at` (timestamptz)
- `attendees` (jsonb)
- `venture` (text — defaulted from `account`, overridable)
- `related_meeting_id` (uuid, nullable, foreign key)

### `contacts`
Lightweight contact directory. Auto-populated from meeting attendees and email senders; refined manually as needed.

- `full_name` (text)
- `emails` (jsonb)
- `phone` (text, nullable)
- `ventures` (jsonb — list of ventures this contact is associated with)
- `notes` (text, nullable)

### `decisions`
Decisions made in meetings or via WhatsApp. Searchable so you can ask "what did I decide about X".

- `statement` (text — the decision in one sentence)
- `made_at` (timestamptz)
- `made_in` (text — `meeting:<id>` / `message:<id>` / `manual`)
- `venture` (text)
- `rationale` (text, nullable)

### `documents`
Documents Daniel attaches or the system extracts (whiteboards, business cards, PDFs).

- `kind` (text — `whiteboard` / `business_card` / `pdf` / `image` / `other`)
- `source` (text — where it came from)
- `blob_url` (text — pointer into S3-compatible storage)
- `extracted_text` (text, nullable — OCR output)
- `summary` (text, nullable)
- `related_meeting_id` (uuid, nullable, foreign key)

## Audit + observability

- `extractions` — one row per LLM extraction call: prompt, model, tokens in/out, cost, output.
- `events_log` — generic system event log (workflow runs, errors).

These are added in `schema_v1.sql` alongside the core tables.
