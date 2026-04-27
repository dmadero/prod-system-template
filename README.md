# productivity-system

Daniel's personal AI productivity system. Captures, processes, plans, and acts — sovereign data, mobile-first, conversational via WhatsApp.

## Quickstart

If you're a human reading this for the first time:

1. **`docs/overview.md`** — what this is and why
2. **`phases/README.md`** — what's done and what's next
3. **`runbooks/bring-up-from-zero.md`** — how to rebuild on different hardware

If you're Claude Code, start with **`CLAUDE.md`**.

## Stack

- Hetzner CX22 VPS running Coolify (self-hosting PaaS)
- Self-hosted Supabase (Postgres + REST + Studio + auth)
- n8n for workflow orchestration
- Claude API for reasoning, Whisper for audio
- Meta Cloud API direct for WhatsApp
- Notion as the read/dashboard surface
- Pocket by HeyPocket for ambient capture, ingested via its Claude Connector (MCP)

## Domain

`suasie.co` — Cloudflare DNS, Google Workspace email.

- `automation.suasie.co` — Coolify dashboard
- `n8n.suasie.co` — n8n editor (Cloudflare Tunnel, no public ports)
- `db.suasie.co` — Supabase Studio (Cloudflare Tunnel, no public ports)
- `wa.suasie.co` — Meta WhatsApp webhook (the only public-facing endpoint)

## Companion docs

The mobile-friendly dashboard for Daniel lives in Notion:
https://www.notion.so/34f1e518c93a8137a1c8d92a6da8429d

This repo is the operational source of truth.
