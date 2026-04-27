# Overview

> The canonical, mobile-friendly version of this lives in Notion: https://www.notion.so/34f1e518c93a817487a0c44f51d56a32 — keep that one and this one in rough sync.

## One-liner

A self-hosted automation brain that captures everything happening in Daniel's day, turns conversation and inbox into structured tasks, and lets him talk to it from his phone via WhatsApp — with the data underneath owned end-to-end.

## Vision

Daniel runs multiple ventures (Alma IVF, AlmaOS, Pronacera, RHRI, Alma Medica). The bottleneck is that information lives in fragments: meetings happen, decisions get made, follow-ups get forgotten, the inbox compounds. This system is the stitcher — it listens across tools, extracts what matters, files it correctly, nudges at the right moment, and is reachable from his phone. It is *his* (his data, his infra, swappable parts) — not a SaaS contract he can't unwind.

## Capability scope

Four verbs, in order of how data flows:

**📥 Capture.** Pull Google Calendar events, watch Gmail, ingest Notion AI Meeting Notes, ingest Pocket recordings (via its Claude Connector MCP), receive ad-hoc input from WhatsApp.

**🧠 Process.** Extract action items, decisions, dates, and people from any captured artifact. Tag against the relevant venture. De-duplicate. Detect follow-up patterns.

**📝 Plan.** Maintain a single canonical task list, projected into Notion. Generate a daily plan each morning, a weekly review each Sunday.

**💬 Act.** Reachable via WhatsApp for ask-anything, capture, nudge, confirm. Send proactive nudges (morning briefing, evening review, T+15 meeting follow-ups).

### WhatsApp counterparty scope

- **Phase 1 (MVP):** Daniel only. One counterparty.
- **Phase 2 (post-MVP, deferred):** Trusted-circle capture only — Erin / EA / co-founders can drop tasks via WhatsApp, scoped via a `whatsapp_users` table with `capture_only` permission.
- **Hard out of scope for this build:** replying to third parties on Daniel's behalf, group-chat listening, clinic/patient WhatsApp use cases. The clinic case is a future *separate* system; this build is its learning vehicle.

## Target architecture

See `architecture.md` for the diagram and the per-layer tool choices with switch-cost analysis.

Five layers:

1. **Capture connectors** (n8n workflows, cron + webhook + poll)
2. **Brain:** n8n orchestrator + Claude API + Whisper
3. **Sovereign data:** Postgres (via self-hosted Supabase) + S3-compatible object storage (Backblaze B2)
4. **Surfaces:** Notion (read), WhatsApp via Meta Cloud API direct, iOS Shortcuts
5. **Hosting:** Hetzner CX22 VPS + Coolify, with a documented migration path to a Mac mini at home

## Out of scope (first 6 weeks)

- Multi-user access in MVP (Phase 2 trusted-circle capture is post-MVP)
- WhatsApp replying on Daniel's behalf to third parties
- WhatsApp group-chat listening
- Clinic / patient WhatsApp comms (separate future system)
- Replacing Notion as the writing surface
- Building a custom mobile app
- Replacing email / calendar clients
- CRM-grade contact enrichment
- Cross-venture analytics dashboards (different project)
- Local LLM (deferred until after MVP)
