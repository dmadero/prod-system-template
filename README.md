# productivity-system

A personal AI productivity system. Captures, processes, plans, and acts — sovereign data, mobile-first, conversational via WhatsApp.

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

`YOUR_DOMAIN.tld` — Cloudflare DNS.

- `automation.YOUR_DOMAIN.tld` — Coolify dashboard
- `n8n.YOUR_DOMAIN.tld` — n8n editor (Cloudflare Tunnel, no public ports)
- `db.YOUR_DOMAIN.tld` — Supabase Studio (Cloudflare Tunnel, no public ports)
- `wa.YOUR_DOMAIN.tld` — Meta WhatsApp webhook (the only public-facing endpoint)

## Companion docs

The mobile-friendly dashboard lives in Notion: YOUR_NOTION_HUB_URL

This repo is the operational source of truth.
