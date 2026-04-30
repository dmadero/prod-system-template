-- ============================================================================
-- Migration 001 — Add projects table + extend tasks for Notion hierarchy
-- ============================================================================
-- Apply in Supabase SQL Editor. Idempotent — safe to re-run.
-- ============================================================================

-- ============================================================================
-- projects
-- ============================================================================
CREATE TABLE IF NOT EXISTS projects (
  id                uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  notion_page_id    text UNIQUE,
  name              text NOT NULL,
  status            text,
  priority          text,
  owner             text,
  starts_at         timestamptz,
  ends_at           timestamptz,
  venture           text DEFAULT 'personal'
                    CHECK (venture IN ('venture_b', 'venture_c', 'venture_d', 'venture_e', 'venture_f', 'personal')),
  notion_updated_at timestamptz,
  created_at        timestamptz NOT NULL DEFAULT now(),
  updated_at        timestamptz NOT NULL DEFAULT now()
);
CREATE INDEX IF NOT EXISTS idx_projects_status ON projects (status);
CREATE INDEX IF NOT EXISTS idx_projects_venture ON projects (venture);
DROP TRIGGER IF EXISTS trg_projects_updated_at ON projects;
CREATE TRIGGER trg_projects_updated_at BEFORE UPDATE ON projects
  FOR EACH ROW EXECUTE FUNCTION set_updated_at();

-- ============================================================================
-- Extend tasks
-- ============================================================================
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS project_id     uuid REFERENCES projects(id) ON DELETE SET NULL;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS parent_task_id uuid REFERENCES tasks(id) ON DELETE SET NULL;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS priority       text;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS assignee       text;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS tags           jsonb DEFAULT '[]'::jsonb;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS summary        text;

CREATE INDEX IF NOT EXISTS idx_tasks_project_id     ON tasks (project_id);
CREATE INDEX IF NOT EXISTS idx_tasks_parent_task_id ON tasks (parent_task_id);
