-- ============================================================================
-- AI Productivity System — schema v1
-- ============================================================================
-- Apply this in Supabase SQL Editor (Studio → SQL Editor → New query → paste → run).
-- Idempotent — safe to re-run.
-- See docs/data-model.md for what each table is for.
-- ============================================================================

-- Required extensions
CREATE EXTENSION IF NOT EXISTS "pgcrypto";   -- gen_random_uuid()
CREATE EXTENSION IF NOT EXISTS "vector";      -- pgvector for meeting/email semantic search (Phase 03)

-- ============================================================================
-- Helper: updated_at trigger function
-- ============================================================================
CREATE OR REPLACE FUNCTION set_updated_at()
RETURNS trigger AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- tasks
-- ============================================================================
CREATE TABLE IF NOT EXISTS tasks (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title         text NOT NULL,
  status        text NOT NULL DEFAULT 'open'
                CHECK (status IN ('open', 'in_progress', 'done', 'cancelled')),
  due_at        timestamptz,
  venture       text NOT NULL DEFAULT 'personal'
                CHECK (venture IN ('venture_b', 'venture_c', 'venture_d', 'venture_e', 'venture_f', 'personal')),
  source_kind   text CHECK (source_kind IN ('meeting', 'email', 'whatsapp', 'manual', 'pocket')),
  source_ref    jsonb,
  notion_page_id text,
  notion_updated_at timestamptz,
  completed_at  timestamptz,
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_tasks_status ON tasks (status);
CREATE INDEX IF NOT EXISTS idx_tasks_venture ON tasks (venture);
CREATE INDEX IF NOT EXISTS idx_tasks_due_at ON tasks (due_at) WHERE status = 'open';
DROP TRIGGER IF EXISTS trg_tasks_updated_at ON tasks;
CREATE TRIGGER trg_tasks_updated_at BEFORE UPDATE ON tasks
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- meetings
-- ============================================================================
CREATE TABLE IF NOT EXISTS meetings (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title         text,
  started_at    timestamptz,
  ended_at      timestamptz,
  attendees     jsonb DEFAULT '[]'::jsonb,
  source_kind   text CHECK (source_kind IN ('notion_meeting_note', 'pocket_recording', 'calendar_only', 'manual')),
  source_ref    jsonb,
  transcript_url text,
  summary       text,
  embedding     vector(1024),  -- for semantic search; populate when extracting
  action_items_extracted_at timestamptz,
  venture       text DEFAULT 'personal'
                CHECK (venture IN ('venture_b', 'venture_c', 'venture_d', 'venture_e', 'venture_f', 'personal')),
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_meetings_started_at ON meetings (started_at DESC);
CREATE INDEX IF NOT EXISTS idx_meetings_venture ON meetings (venture);
CREATE INDEX IF NOT EXISTS idx_meetings_pending_extraction ON meetings (started_at)
  WHERE action_items_extracted_at IS NULL;
DROP TRIGGER IF EXISTS trg_meetings_updated_at ON meetings;
CREATE TRIGGER trg_meetings_updated_at BEFORE UPDATE ON meetings
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- messages (WhatsApp + email + future channels)
-- ============================================================================
CREATE TABLE IF NOT EXISTS messages (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  channel       text NOT NULL CHECK (channel IN ('whatsapp', 'email', 'telegram')),
  direction     text NOT NULL CHECK (direction IN ('inbound', 'outbound')),
  sender        text NOT NULL,    -- phone number / email address
  recipient     text,             -- for outbound
  body          text,
  audio_url     text,
  media_urls    jsonb DEFAULT '[]'::jsonb,
  external_id   text,             -- Meta wamid, Gmail message-id, etc.
  intent        text,             -- output of classifier
  related_task_id uuid REFERENCES tasks(id) ON DELETE SET NULL,
  related_meeting_id uuid REFERENCES meetings(id) ON DELETE SET NULL,
  processed_at  timestamptz,
  source_ref    jsonb,
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_messages_sender ON messages (sender);
CREATE INDEX IF NOT EXISTS idx_messages_external_id ON messages (external_id);
CREATE INDEX IF NOT EXISTS idx_messages_unprocessed ON messages (created_at)
  WHERE processed_at IS NULL;
DROP TRIGGER IF EXISTS trg_messages_updated_at ON messages;
CREATE TRIGGER trg_messages_updated_at BEFORE UPDATE ON messages
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- events (calendar)
-- ============================================================================
CREATE TABLE IF NOT EXISTS events (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  calendar_event_id text NOT NULL,
  account       text NOT NULL,    -- 'YOUR_PRIMARY_ACCOUNT@gmail.com' or 'YOUR_SECONDARY_ACCOUNT@gmail.com'
  title         text,
  starts_at     timestamptz,
  ends_at       timestamptz,
  attendees     jsonb DEFAULT '[]'::jsonb,
  venture       text DEFAULT 'personal'
                CHECK (venture IN ('venture_b', 'venture_c', 'venture_d', 'venture_e', 'venture_f', 'personal')),
  related_meeting_id uuid REFERENCES meetings(id) ON DELETE SET NULL,
  raw           jsonb,            -- full Google Calendar event payload for re-extraction later
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now(),
  UNIQUE (account, calendar_event_id)
);
CREATE INDEX IF NOT EXISTS idx_events_starts_at ON events (starts_at);
CREATE INDEX IF NOT EXISTS idx_events_account ON events (account);
DROP TRIGGER IF EXISTS trg_events_updated_at ON events;
CREATE TRIGGER trg_events_updated_at BEFORE UPDATE ON events
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- contacts
-- ============================================================================
CREATE TABLE IF NOT EXISTS contacts (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  full_name     text,
  emails        jsonb DEFAULT '[]'::jsonb,
  phone         text,
  ventures      jsonb DEFAULT '[]'::jsonb,
  notes         text,
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_contacts_emails_gin ON contacts USING gin (emails);
DROP TRIGGER IF EXISTS trg_contacts_updated_at ON contacts;
CREATE TRIGGER trg_contacts_updated_at BEFORE UPDATE ON contacts
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- decisions
-- ============================================================================
CREATE TABLE IF NOT EXISTS decisions (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  statement     text NOT NULL,
  made_at       timestamptz,
  made_in_kind  text CHECK (made_in_kind IN ('meeting', 'message', 'manual')),
  made_in_id    uuid,             -- foreign key to meetings or messages depending on kind
  venture       text DEFAULT 'personal'
                CHECK (venture IN ('venture_b', 'venture_c', 'venture_d', 'venture_e', 'venture_f', 'personal')),
  rationale     text,
  embedding     vector(1024),
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_decisions_made_at ON decisions (made_at DESC);
CREATE INDEX IF NOT EXISTS idx_decisions_venture ON decisions (venture);
DROP TRIGGER IF EXISTS trg_decisions_updated_at ON decisions;
CREATE TRIGGER trg_decisions_updated_at BEFORE UPDATE ON decisions
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- documents (whiteboards, business cards, PDFs, etc.)
-- ============================================================================
CREATE TABLE IF NOT EXISTS documents (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  kind          text CHECK (kind IN ('whiteboard', 'business_card', 'pdf', 'image', 'other')),
  source        text,
  blob_url      text NOT NULL,
  extracted_text text,
  summary       text,
  embedding     vector(1024),
  related_meeting_id uuid REFERENCES meetings(id) ON DELETE SET NULL,
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_documents_kind ON documents (kind);
DROP TRIGGER IF EXISTS trg_documents_updated_at ON documents;
CREATE TRIGGER trg_documents_updated_at BEFORE UPDATE ON documents
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- audit / observability
-- ============================================================================

-- One row per LLM extraction call. Used to monitor cost + diagnose extraction quality.
CREATE TABLE IF NOT EXISTS extractions (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  workflow_name text NOT NULL,
  source_kind   text,
  source_id     uuid,
  model         text NOT NULL,
  prompt        text,
  response      jsonb,
  tokens_in     integer,
  tokens_out    integer,
  cost_usd      numeric(10, 6),
  duration_ms   integer,
  error         text,
  created_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_extractions_workflow ON extractions (workflow_name, created_at DESC);

-- Generic system event log for workflow runs, errors, milestones.
CREATE TABLE IF NOT EXISTS events_log (
  id            uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  kind          text NOT NULL,
  level         text NOT NULL DEFAULT 'info' CHECK (level IN ('debug', 'info', 'warn', 'error')),
  workflow_name text,
  message       text,
  context       jsonb,
  created_at    timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_events_log_level_kind ON events_log (level, kind, created_at DESC);

-- ============================================================================
-- whatsapp_users (Phase 2 — trusted-circle capture; defined now for forward compat)
-- ============================================================================
CREATE TABLE IF NOT EXISTS whatsapp_users (
  phone         text PRIMARY KEY,
  display_name  text,
  permissions   text[] NOT NULL DEFAULT ARRAY['capture_only'],
  created_at    timestamptz NOT NULL DEFAULT now(),
  updated_at    timestamptz NOT NULL DEFAULT now()
);
DROP TRIGGER IF EXISTS trg_whatsapp_users_updated_at ON whatsapp_users;
CREATE TRIGGER trg_whatsapp_users_updated_at BEFORE UPDATE ON whatsapp_users
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- Daniel's own number — seed in Phase 03
-- INSERT INTO whatsapp_users (phone, display_name, permissions)
--   VALUES ('+52...', 'Daniel', ARRAY['capture_only', 'read_all', 'admin'])
--   ON CONFLICT (phone) DO NOTHING;

-- ============================================================================
-- Done.
-- ============================================================================
