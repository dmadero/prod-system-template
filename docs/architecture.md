# Architecture

## Diagram

```mermaid
flowchart LR
  subgraph Capture["📥 Capture"]
    GCal[Google Calendar]
    Gmail[Gmail]
    NotionMtg[Notion AI<br/>Meeting Notes]
    Pocket[Pocket<br/>via Claude MCP]
    WAin[WhatsApp inbound]
  end

  subgraph Brain["🧠 Brain"]
    n8n[n8n workflows]
    LLM[Claude API<br/>+ Whisper]
  end

  subgraph Data["🗄️ Sovereign data"]
    PG[(Postgres /<br/>Supabase)]
    Files[(Object storage<br/>S3-compatible)]
  end

  subgraph Surfaces["📱 Surfaces"]
    NotionUI[Notion<br/>read + light edit]
    WAout[WhatsApp bot]
    iOSsh[iOS Shortcuts]
  end

  GCal --> n8n
  Gmail --> n8n
  NotionMtg --> n8n
  Pocket --> n8n
  WAin --> n8n

  n8n <--> LLM
  n8n <--> PG
  n8n --> Files

  n8n --> NotionUI
  n8n --> WAout
  iOSsh --> n8n
  NotionUI -. "edits" .-> n8n
```

## Tool choices and trade-offs

| Layer | Pick | Alternatives | Why this | Switch cost |
|---|---|---|---|---|
| Orchestrator | **n8n** (self-hosted) | Make, Zapier, Pipedream, Activepieces, Windmill | MIT, ~400 integrations, JSON-exportable workflows | Low — Activepieces is a near-clone |
| Database | **Postgres** via self-hosted Supabase | Notion-as-DB, Airtable, raw Postgres, PocketBase | Relational + portable + great tooling | Low — it's just Postgres |
| LLM | **Claude API** + **Whisper** for audio | OpenAI, local Llama via Ollama | Best reasoning at the price; clean fallback | Medium — prompts may need tuning |
| WhatsApp | **Meta Cloud API** (direct) | Twilio, WAHA self-hosted, wa-automate | Official, no middleman, free for first 1k convos/mo | Low — WAHA fallback documented |
| Hosting | **Hetzner CX22 + Coolify** | Mac mini at home, Pi, Railway, Render | Reliable + cheap + sovereign-ready | Low — Coolify supports moving stacks |
| Surfaces | **Notion** + **WhatsApp** + **iOS Shortcuts** | Obsidian, Apple Reminders, Slack | Already in your daily flow | Low — surfaces are easiest to swap |

## The big trade-off

Claude API is the only non-sovereign piece in the MVP. Intentional: prompts are portable, structured output is JSON, and there's a documented fallback (Llama via Ollama, evaluated in Week 5). Meta Cloud API is sovereign-adjacent — single official vendor, no middleman — with WAHA as the self-hosted backup if Meta becomes painful.

## Hosting + self-host optionality

Hetzner CX22 (€4.51/mo, 2 vCPU / 4 GB RAM / 40 GB SSD, Helsinki). Because the entire stack is Docker + Postgres + JSON workflows in git, migration to a dedicated Mac mini at home (M4 base, 16 GB RAM, ~$599, fanless) is a runbook, not a redesign:

1. Install Coolify on the new box.
2. Restore the latest Postgres dump.
3. Swap DNS via Cloudflare (Tunnel or A-record).
4. Decommission Hetzner (or keep it as a hot backup).

The Week 5 hardening pass writes and tests this runbook.

## Security posture

- **Where data lives.** Postgres on the VPS, encrypted at rest. Daily `pg_dump` to Backblaze B2 (~$0.005/GB).
- **Secrets.** Coolify secret store. Never in workflow JSON exports.
- **Auth.** n8n editor and Supabase Studio behind Cloudflare Tunnel — no public ports open. Only `wa.YOUR_DOMAIN.tld` (the Meta webhook) is publicly reachable, and it's signed via Meta's `X-Hub-Signature-256` header against the app secret.
- **Backups.** Daily DB snapshot + weekly object-storage snapshot + monthly full-VM snapshot via Hetzner.
- **Audit.** Every workflow logs to an `events` table; every LLM call logs prompt + response + cost.
