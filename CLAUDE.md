# AI Productivity System

A self-hosted automation brain that captures Daniel's day across Calendar, Gmail, Notion, Pocket, and WhatsApp — and lets him interact with it from his phone via WhatsApp (Meta Cloud API direct). All durable state lives in Postgres on infra Daniel controls.

## Operating principles

1. **Sovereignty.** Durable state lives in Postgres on infra Daniel controls. Third-party tools are surfaces and connectors, never the system of record.
2. **Portability.** Every component is replaceable in under a week. Workflow definitions are JSON files in this repo.
3. **Mobile-first.** If a daily action requires a laptop, it doesn't count as shipped.
4. **Notion as glass.** Notion is the user-facing dashboard. Postgres is the truth.
5. **Composability.** Each capability is a workflow with clear inputs and outputs.
6. **Cheap before clever.** Boring tools first; optimize after the loop closes.

## Filesystem map

```
CLAUDE.md            ← this file (always loaded)
README.md            ← human onboarding (Claude won't reload this)

docs/                ← design — load on demand
  overview.md          ← condensed architectural overview
  architecture.md      ← diagram + tool choices
  data-model.md        ← Postgres schema notes
  decisions.md         ← append-only decision log
  open-questions.md    ← current unknowns only

phases/              ← work plans, one folder per phase
  README.md            ← phase index with status
  {NN-name}/
    CLAUDE.md          ← phase-specific context (auto-loaded when in folder)
    plan.md            ← week plan (outcome, DoD, risk)
    tasks/{NN-name}.md ← one file per atomic task with frontmatter
    notes.md           ← append-only journal for the phase

db/                  ← schema + migrations
workflows/           ← n8n JSON exports, one file per workflow
runbooks/            ← operational procedures
secrets/README.md    ← pointer only — actual secrets live in Coolify
.claude/commands/    ← Claude Code slash commands
```

## How to work in this repo

**Starting a session.** Read this file → `phases/{current}/CLAUDE.md` → the specific task file you're about to work on. Do **not** load the whole `phases/` tree or the `docs/` folder unless the task asks for it.

**Working a task.** Use the `/start-task` slash command, which reads the task file and creates a TodoList from its steps.

**Finishing a task.** Update the task's frontmatter (`status: done`), append a one-line entry to `phases/{current}/notes.md` (`YYYY-MM-DD — what changed — any gotcha`), and check it off in the phase's `plan.md`. Use `/finish-task` to do this in one step.

**Making a decision.** Append to `docs/decisions.md` with the date and rationale. Mirror the entry to the Notion Decisions log so Daniel sees it on mobile.

**Discovering an unknown.** Add to `docs/open-questions.md` with a proposed answer and a target resolution phase.

**Never** put real secrets in this repo. They live in Coolify. Reference them by name (e.g. `META_APP_SECRET`, `ANTHROPIC_API_KEY`).

## Conventions

- Task file names: `NN-short-kebab-case.md` where `NN` is a two-digit ordinal within the phase.
- Each task file has YAML frontmatter: `status: pending|in-progress|done`, `prereqs: [list of task ids]`, `unblocks: [list]`.
- Decisions are dated `YYYY-MM-DD` and signed with the rationale, not just the choice.
- Notes are append-only. Don't rewrite history.

## Current state

- **Currently in:** `phases/00-foundations/`
- **Domain:** `suasie.co` (DNS at Cloudflare, Google Workspace email preserved)
- **Hosting:** Hetzner CX22 — to be provisioned in `phases/00-foundations/tasks/02-hetzner-vps.md`
- **Long-running approval in flight:** Meta Business verification (Task 04)
- **Companion device on the way:** Pocket by HeyPocket (Task 07)

## Where the canonical "explanation for humans" lives

The Notion AI Productivity System hub is the mobile-friendly dashboard:
https://www.notion.so/34f1e518c93a8137a1c8d92a6da8429d

When making decisions or completing milestones, mirror the headline to Notion. The repo is the operational source of truth; Notion is the surface Daniel reads on his phone.
