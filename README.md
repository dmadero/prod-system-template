# AI Productivity System — Template

A self-hosted automation brain that captures your day, extracts what matters, and lets you interact with it from your phone via WhatsApp. All data lives on infrastructure you own and control.

This is a **template repo** — a starting scaffold + working methodology for building the system from scratch using Claude Code as your pair programmer. Fork it, personalize it, and follow the phase plan.

---

## What it does

Four verbs, in order of how data flows:

**Capture.** Pull Google Calendar events, watch Gmail, ingest Notion AI Meeting Notes, ingest Pocket recordings, receive ad-hoc input via WhatsApp.

**Process.** Extract action items, decisions, and follow-ups from any captured artifact using Claude API. Tag against your ventures. De-duplicate.

**Plan.** Maintain a single canonical task list mirrored into Notion. Generate a daily plan each morning, a weekly review each Sunday.

**Act.** Reach the system from your phone — ask anything, capture a thought, confirm a follow-up. Get proactive nudges: morning briefing, evening review, T+15 meeting follow-ups.

---

## Design principles

1. **Sovereignty.** Durable state lives in Postgres on infra you control. Third-party tools are surfaces and connectors, never the system of record.
2. **Portability.** Every component is replaceable in under a week. Workflow definitions are JSON files in this repo.
3. **Mobile-first.** If a daily action requires a laptop, it doesn't count as shipped.
4. **Notion as glass.** Notion is your dashboard. Postgres is the truth.
5. **Composability.** Each capability is a workflow with clear inputs and outputs.
6. **Cheap before clever.** Boring tools first; optimize after the loop closes.

---

## Tech stack

| Layer | Tool | Why |
|---|---|---|
| Hosting | [Hetzner CX22](https://hetzner.com) + [Coolify](https://coolify.io) | ~€5/mo, self-hostable, Docker-native |
| Database | [Supabase](https://supabase.com) (self-hosted) | Postgres + Studio UI + REST — portable |
| Orchestrator | [n8n](https://n8n.io) (self-hosted) | Visual workflows, JSON-exportable, 400+ integrations |
| LLM | [Claude API](https://anthropic.com) + Whisper | Reasoning + audio transcription |
| WhatsApp | [Meta Cloud API](https://developers.facebook.com/docs/whatsapp/cloud-api/) | Official, no middleman, free first 1k conversations/mo |
| DNS + Tunnel | [Cloudflare](https://cloudflare.com) | Free Tunnel keeps admin surfaces off the public internet |
| Dashboard | [Notion](https://notion.so) | Mobile-friendly read surface; Postgres is the source of truth |
| Ambient capture | [Pocket by HeyPocket](https://heypocket.ai) | Wearable recorder; ingested via Claude Connector (MCP) |

**No public ports** except the WhatsApp webhook. Everything else (n8n, Supabase Studio, Coolify) runs behind a Cloudflare Tunnel with email-gated Cloudflare Access.

---

## Architecture

```
                     ┌─────────────────────────────┐
  CAPTURE            │                             │
  ─────────          │      n8n (orchestrator)     │
  Google Calendar ──▶│                             │──▶ Notion (dashboard)
  Gmail ────────────▶│  ┌─────────────────────┐   │──▶ WhatsApp bot
  Notion meetings ──▶│  │   Claude API        │   │──▶ iOS Shortcuts
  Pocket (MCP) ─────▶│  │   + Whisper audio   │   │
  WhatsApp inbound ─▶│  └─────────────────────┘   │
                     │              │              │
                     └──────────────┼──────────────┘
                                    │
                             ┌──────▼──────┐
                             │  Postgres   │  ← system of record
                             │ (Supabase)  │
                             └─────────────┘
```

---

## Repository layout

```
CLAUDE.md            ← operating instructions for Claude Code (always loaded)
README.md            ← this file

docs/                ← design docs, load on demand
  overview.md          ← system overview and vision
  architecture.md      ← diagram + tool choices with switch-cost analysis
  data-model.md        ← Postgres schema documentation
  decisions.md         ← append-only decision log
  open-questions.md    ← unresolved questions with proposed answers

phases/              ← the build plan, one folder per phase
  README.md            ← phase index with current status
  {NN-name}/
    CLAUDE.md          ← phase context (Claude auto-loads this)
    plan.md            ← week plan with task table
    tasks/{NN}.md      ← one atomic task per file with YAML frontmatter
    notes.md           ← append-only journal

db/
  schema_v1.sql        ← full Postgres DDL
  migrations/          ← incremental migrations

workflows/           ← n8n JSON exports, one file per workflow
runbooks/            ← operational procedures (restore, rotate keys, etc.)
secrets/README.md    ← pointer only — real secrets live in Coolify
.claude/commands/    ← Claude Code slash commands (/start-task, /finish-task)
```

---

## The build plan

Seven phases, 4–6 weeks end to end:

| # | Phase | Outcome |
|---|---|---|
| 00 | **Foundations** | VPS + Coolify + DNS + Google OAuth + Meta verification submitted |
| 01 | **Data orchestration** | Supabase + n8n deployed; Notion ↔ Postgres task sync live |
| 02 | **Capture** | Calendar, Gmail, Notion meetings, Pocket all flowing into Postgres |
| 03 | **WhatsApp brain** | Inbound messages routed to intents; voice memos transcribed |
| 04 | **Automation loop** | Morning briefing, meeting follow-ups, evening + weekly reviews on cron — **MVP** |
| 05 | **Hardening** | Backups, switch tests, runbooks, cost dashboard |
| 06 | **Expansion** | Optional buffer — pick 1–2 themes after MVP ships |

Each phase has a `plan.md` with a task table, individual task files with YAML frontmatter (`status: pending|in-progress|done`), and an append-only `notes.md` journal.

---

## How to use this template

### 1. Fork and personalize

Click **Use this template** on GitHub, clone your new repo, then open `CLAUDE.md` and update:
- `YOUR_DOMAIN.tld` → your actual domain
- `YOUR_NOTION_HUB_URL` → your Notion workspace URL
- The `Currently in:` line → `phases/00-foundations/`

Clear `docs/decisions.md` entries and start fresh with your own choices.

### 2. Have these ready before you start

Phase 00 walks you through each, but gather them first:

- A domain with DNS at Cloudflare
- A Hetzner (or any Linux VPS) account
- A Google Cloud project with OAuth credentials for Gmail + Calendar
- A Meta developer account with a WhatsApp Business Account
- A Notion workspace with a Tasks and Projects database
- A Pocket by HeyPocket device (optional — skip Phase 02's Pocket task if not using it)

### 3. Work with Claude Code

This repo is designed to be built with [Claude Code](https://claude.ai/code) as your pair programmer. The `CLAUDE.md` file acts as a persistent system prompt — it tells Claude how the repo works, what conventions to follow, and where it currently is in the build.

**Start a task:**
```
/start-task
```
Claude reads the task file and creates a checklist from its steps.

**Finish a task:**
```
/finish-task
```
Claude marks the task done, appends a journal entry to `notes.md`, ticks the row in `plan.md`, and commits.

### 4. Secrets

**Never put secrets in this repo.** All credentials live in Coolify's secret store. Task files reference them by name (e.g. `ANTHROPIC_API_KEY`, `META_APP_SECRET`). The `secrets/README.md` documents what exists and where.

### 5. Workflow exports

When you build or modify an n8n workflow, export it as JSON and commit it to `workflows/`. This is your portability guarantee — any workflow can be re-imported on a fresh n8n instance from the repo alone.

---

## Placeholders to fill in

Search for these and replace before starting:

| Placeholder | What to put |
|---|---|
| `YOUR_DOMAIN.tld` | Your domain (e.g. `yourdomain.com`) |
| `YOUR_NOTION_HUB_URL` | Your Notion dashboard page URL |
| `YOUR_NOTION_DECISIONS_URL` | Your Notion decisions log URL |
| `YOUR_PRIMARY_ACCOUNT@gmail.com` | Your primary Gmail address |
| `YOUR_SECONDARY_ACCOUNT@gmail.com` | A second Google account, or remove that workflow branch |
| `YOUR_SECONDARY_DOMAIN.com` | Domain of your second Google Workspace account |
| `YOUR_VENTURE_A`, `YOUR_VENTURE_B`, … | Your venture or context tags (used in DB rows) |
| `YOUR_PROJECTS_DB_ID` | Notion Projects database ID |
| `YOUR_TASKS_DB_ID` | Notion Tasks database ID |

Credential IDs in workflow JSONs (`YOUR_POSTGRES_CRED_ID`, `YOUR_GCAL_PRIMARY_CRED_ID`, etc.) are populated automatically when you import the workflows into n8n — no manual JSON editing needed.

---

## Costs (rough, as of 2026)

| Item | Cost |
|---|---|
| Hetzner CX22 VPS | ~€5/mo |
| Cloudflare (DNS + Tunnel + Access) | Free |
| Claude API | Pay-per-use; ~$5–15/mo at MVP scale |
| Backblaze B2 (backups) | ~$0.005/GB/mo |
| Meta WhatsApp | Free for first 1,000 conversations/mo |
| Notion | Free or Plus tier |
| **Total** | **~$15–25/mo** |

---

## License

MIT. Fork it, adapt it, make it yours.
