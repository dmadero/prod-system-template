-- ============================================================================
-- Migration 003 — Add project hierarchy (parent_project_id self-relation)
-- ============================================================================
-- Mirrors Notion's "Main Project" relation property.
-- The inverse ("Sub-project" relation) is derived via reverse lookup.
-- ============================================================================

ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id        uuid REFERENCES projects(id) ON DELETE SET NULL;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS notion_parent_project_id text;

CREATE INDEX IF NOT EXISTS idx_projects_parent_project_id ON projects (parent_project_id);
