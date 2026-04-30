# Phases

The 4–6 week build, broken into seven phases. Each has its own folder with a `plan.md`, a `tasks/` directory, and an append-only `notes.md` journal.

| # | Folder | Outcome | Status | Target dates |
|---|---|---|---|---|
| 00 | `00-foundations/` | Hosting + accounts ready; SSL working; approvals submitted | in-progress | 2026-04-27 → 2026-05-03 |
| 01 | `01-data-orchestration/` | n8n + Postgres up; Notion ↔ Postgres bidi task sync | done | 2026-05-04 → 2026-05-10 |
| 02 | `02-capture/` | Calendar, Gmail, Notion meetings, Pocket all flowing into Postgres | in-progress | 2026-05-11 → 2026-05-17 |
| 03 | `03-whatsapp/` | WhatsApp brain: capture, query, voice memos, intent routing | pending | 2026-05-18 → 2026-05-24 |
| 04 | `04-automation-loop/` | **MVP** — daily briefings, meeting follow-ups, evening + weekly reviews running on cron | pending | 2026-05-25 → 2026-05-31 |
| 05 | `05-hardening/` | Backups, switch tests, runbooks, cost dashboard | pending | 2026-06-01 → 2026-06-07 |
| 06 | `06-expansion/` | Optional — buffer or feature expansion | pending | 2026-06-08 → 2026-06-14 |

## How to enter a phase

When starting work on a phase, change the `Currently in:` line in the root `CLAUDE.md` to point at that phase's folder. Claude Code will pick up the phase's `CLAUDE.md` automatically when operating inside it.

## How to track task status across the repo

Each task file has YAML frontmatter with `status: pending|in-progress|done`. To see what's open across all phases:

```bash
grep -r "^status: pending" phases/ --include="*.md"
```

To see what's currently being worked:

```bash
grep -r "^status: in-progress" phases/ --include="*.md"
```
