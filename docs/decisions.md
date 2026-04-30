# Decisions log

Append-only. Format: `## YYYY-MM-DD — Title` followed by the decision, the rationale, and any rejected alternatives.

When adding a decision here, mirror the headline to the Notion Decisions log so you see it on mobile:
YOUR_NOTION_DECISIONS_URL

---

## 2026-04-27 — Project shape

The system is a personal AI productivity layer with sovereign data on a single VPS. 4–6 week aggressive build, architect-level design depth, tinkerer-level technical comfort, mobile-first surfaces.

**Why:** You run multiple ventures and are the connective tissue between them. Fragmented tooling is the bottleneck, not capacity.

---

## 2026-04-27 — Note-taking device: Pocket by HeyPocket

Wearable AI recorder (heypocket.com). Dual studio mics for in-person, contact mic for phone calls. Records offline, syncs through phone app for transcription + summary.

**Integration path: Pocket's Claude Connector (MCP server).** n8n calls the Claude API with the Pocket MCP enabled to list new recordings, fetch transcripts, and pull summaries. No custom connector required.

**Rejected:** Plaud Note (no Claude Connector), Limitless Pendant (always-on raised privacy concerns), reMarkable / Supernote (handwriting, weak audio), iPhone-only solutions (lacks dedicated capture hardware).

---

## 2026-04-27 — WhatsApp transport: Meta Cloud API direct

Drop Twilio. Use the official Meta Cloud API directly.

**Why:** One fewer vendor in the dependency chain, free for the first 1,000 conversations/month, no markup, more aligned with the sovereignty principle. Use a spare phone number for the WhatsApp Business Account.

**Rejected:** Twilio (adds markup + sender approval friction), WAHA self-hosted as primary (uses WhatsApp Web protocol — technically against WhatsApp ToS for production use). WAHA is documented as the fallback if Meta verification stalls.

---

## 2026-04-27 — WhatsApp counterparty scope

- **Phase 1 (MVP):** you only. One counterparty.
- **Phase 2 (post-MVP, planned-but-deferred):** Trusted-circle capture only — trusted contacts can WhatsApp the bot to drop tasks into your queue, scoped via a `whatsapp_users` table with `capture_only` permission.
- **Hard out of scope:** replying to third parties on your behalf, group-chat listening, clinic/patient WhatsApp comms.

The clinic case is a *separate future system*. This build is the learning vehicle for it.

---

## 2026-04-27 — Hosting: Hetzner CX22 now, Mac mini M4 future option

Hetzner CX22 (€4.51/mo, 2 vCPU / 4 GB RAM / 40 GB SSD, Helsinki) running Coolify is the production host.

**Why not the M2 MacBook Air:** It's your daily driver, 8 GB RAM is too tight once macOS overhead and the Supabase stack are accounted for, and using a laptop as the server contradicts the always-on / mobile-first principles.

**Future-optionality target:** dedicated Mac mini M4 (16 GB RAM, ~$599, fanless, ~5 W idle). Migration is a runbook (write Coolify on new box, restore Postgres dump, swap DNS), authored and tested in the Week 5 hardening pass.

**Rejected:** Mac mini at home as primary today (added Week 0 friction, requires Cloudflare Tunnel before Daniel has hands-on Coolify experience). Dual-host warm-standby (over-engineered for single-user scale).

---

## 2026-04-27 — Calendars in scope

`YOUR_PRIMARY_ACCOUNT@gmail.com` (personal) and `YOUR_SECONDARY_ACCOUNT@gmail.com` (Venture B Workspace). Both calendars polled and merged into the `events` table; default venture tag derived from the originating account (overridable per-event).

---

## 2026-04-27 — Domain: YOUR_DOMAIN.tld (DNS at Cloudflare, registrar at Squarespace)

Already-owned domain `YOUR_DOMAIN.tld`. DNS migrated to Cloudflare for the Cloudflare Tunnel pattern; registration kept at Squarespace (transfer to Cloudflare Registrar deferred — small annual saving, not worth the 60-day lock during build).

Subdomains:
- `automation.YOUR_DOMAIN.tld` — Coolify dashboard
- `n8n.YOUR_DOMAIN.tld` — n8n editor (behind Cloudflare Tunnel)
- `db.YOUR_DOMAIN.tld` — Supabase Studio (behind Cloudflare Tunnel)
- `wa.YOUR_DOMAIN.tld` — Meta WhatsApp webhook (the only public-facing surface)

Email is on Google Workspace and was preserved through the DNS migration (MX, SPF, DKIM, DMARC all carried over).

---
