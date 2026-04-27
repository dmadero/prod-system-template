---
description: Mark the current task done, journal the result, update plan.md
---

The user has completed a task. Use this command to close it out cleanly.

If $ARGUMENTS is empty, infer the task from the most recently `in-progress` task file in the current phase. If $ARGUMENTS contains a task identifier (path, short name, or ordinal), use that instead.

Steps to follow:

1. Find the task file. Read its frontmatter and **Verify** section.
2. Confirm with the user that all **Verify** checkboxes are true. If any are not, ask whether to mark the task `done` anyway (and record the gap in `notes.md`) or leave it `in-progress`.
3. Update the task's frontmatter `status: done` (Edit tool, exact string replacement).
4. Append a one-line entry to `phases/{current-phase}/notes.md`, format:
   ```
   - YYYY-MM-DD — completed {task-id} ({task-title}) — {one-line gotcha or "no surprises"}
   ```
   The date is today (use `bash date +%Y-%m-%d` if uncertain).
5. Update the task's row in the phase's `plan.md` — change the `status` column from `in-progress` to `done`.
6. If completing this task `unblocks` other tasks, list them to the user and offer `/start-task` for the next one.
7. If the task generated a decision worth keeping, append it to `docs/decisions.md` AND prompt the user to mirror it to the Notion Decisions log.
8. Mark the corresponding TodoList items complete and clear the list.

Do NOT push to git automatically — the user does that. Optionally suggest a commit message based on what changed.
