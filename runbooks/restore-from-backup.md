# Runbook — Restore from backup

**Goal:** Restore the Postgres database from the most recent Backblaze B2 backup into a clean target (test VM, replacement VM, or Mac mini). Status: stub. Filled in during Phase 05.

## Outline

1. **Identify the latest backup.**
   ```bash
   b2 ls --long b2://productivity-system-backups/postgres/ | tail -7
   ```
2. **Download.**
   ```bash
   b2 download-file b2://productivity-system-backups/postgres/<date>.dump.age ./latest.dump.age
   ```
3. **Decrypt.**
   ```bash
   age -d -i ~/.age/productivity-system.key -o latest.dump latest.dump.age
   ```
4. **Restore.**
   ```bash
   pg_restore --clean --if-exists -d "$DATABASE_URL" latest.dump
   ```
5. **Verify.**
   ```bash
   psql "$DATABASE_URL" -c "SELECT count(*) FROM tasks;"
   psql "$DATABASE_URL" -c "SELECT max(created_at) FROM events;"
   ```
6. **Document** the restore point in `phases/05-hardening/notes.md`.

## Recovery time objective

Target: under 30 minutes for a database-only restore, under 2 hours for a full system rebuild (combine with `bring-up-from-zero.md`).
