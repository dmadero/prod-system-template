# Runbook — Add a new capture source

**Goal:** Wire a new input source (a new tool, a new device, a new app) into the system without breaking what already works. Status: stub. Filled in during Phase 05.

## Pattern

Every capture source follows the same shape:

1. **Trigger.** Webhook (preferred), poll on cron, or queued via API.
2. **Normalize.** Convert source-specific payload into one of: `meetings`, `messages`, `events`, `documents`, or directly `tasks`.
3. **Extract.** If the artifact is unstructured (transcript, email, recording), call Claude with an extraction prompt.
4. **Persist.** Insert into Postgres tables. Always populate `source_kind` and `source_ref` so traceback works.
5. **Mirror to Notion** if the artifact should be visible on mobile.
6. **Audit.** Log to `extractions` (if LLM was called) and `events_log`.

## Steps

1. **Create the n8n workflow.**
2. **Decide on `source_kind` value.** Add it to the `CHECK` constraint in `db/schema_v1.sql` (via a migration if it's a new value).
3. **Test end-to-end** with a known-good input.
4. **Export the workflow** to `workflows/NN-name.json`.
5. **Document** what it does in a one-paragraph entry in `docs/architecture.md` under "Capture sources".
6. **Update `runbooks/bring-up-from-zero.md`** if the new source requires any host-level setup beyond a Coolify secret.

## Examples to check against when adding new sources

- Pocket via Claude Connector (Phase 02 task 04) — cron + LLM extraction
- Gmail webhook (Phase 02 task 02) — webhook + classifier
- Notion AI Meeting Notes poll (Phase 02 task 03) — poll + LLM extraction
