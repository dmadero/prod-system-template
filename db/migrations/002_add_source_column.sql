-- ============================================================================
-- Migration 002 — Add source column for tracking which side authored a change
-- ============================================================================
-- Apply in Supabase SQL Editor. Idempotent — safe to re-run.
-- Future-proofs for Phase 03 reverse sync (Postgres → Notion) where we need
-- to distinguish Notion-authored rows from system/whatsapp-authored ones.
-- Values: 'notion' | 'system' | 'whatsapp' (free-text — no CHECK constraint
-- so we can add new sources without migrations).
-- ============================================================================

ALTER TABLE tasks    ADD COLUMN IF NOT EXISTS source text DEFAULT 'notion';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS source text DEFAULT 'notion';
