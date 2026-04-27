---
description: Load a task file and create a TodoList from its steps to begin work
---

The user wants to start work on a task. The task identifier is in $ARGUMENTS — it can be a task file path (`phases/00-foundations/tasks/02-hetzner-vps.md`), a task short name (`02-hetzner-vps`), or just the ordinal (`02`) if the current phase is unambiguous from the root `CLAUDE.md`.

Steps to follow:

1. Read the root `CLAUDE.md` if not already loaded.
2. Determine the current phase from the `Currently in:` line in the root `CLAUDE.md`. Read that phase's `CLAUDE.md`.
3. Resolve $ARGUMENTS to a task file. Read it.
4. If the task's `status` frontmatter is already `done`, ask the user whether to redo it or pick a different task.
5. If the task's `status` is `pending`, update the frontmatter to `in-progress` (use the Edit tool).
6. Create a TodoList from the **Steps** section of the task file. Each numbered step becomes one todo item. Mark the first one as `in_progress`.
7. Read the task's **Verify** section so you know what success looks like.
8. Read the task's **Notes** section for context.
9. Begin executing. After each step, mark it complete in the TodoList and (if relevant) move on. If a step requires the user to do something manual (sign up for a service, click in a UI), prompt the user clearly and wait for confirmation before marking complete.

Do NOT load other task files unless the current task's `prereqs` reference them. Do NOT load `docs/` unless the task explicitly tells you to.
