# Phase 00 — Notes

Append-only journal. Format: `YYYY-MM-DD — what changed — any gotcha`.

---

- 2026-04-27 — Project kickoff. Overview + Roadmap drafted in Notion. Architectural decisions made: Pocket via Claude Connector, Meta Cloud API direct (Twilio dropped), Hetzner CX22, suasie.co DNS migrated to Cloudflare. Repo scaffold created with this structure.
- 2026-04-28 — Task 06 done. Repo pushed to private GitHub. Starting task 02 (Hetzner CX22 provisioning).
- 2026-04-28 — Task 02 done. CAX11 provisioned at 46.62.173.103 (Helsinki). SSH key hetzner_productivity. Non-root user daniel created, root SSH disabled. UFW active. All 4 DNS A records live in Cloudflare.
- 2026-04-28 — Task 07 in-progress. Pocket MCP connector set up via API key (saved in password manager as POCKET_MCP_TOKEN + POCKET_MCP_URL). Device not yet arrived — smoke test pending hardware delivery.
- 2026-04-28 — Task 05 done. Google Cloud project productivity-system created. Gmail API + Calendar API enabled. OAuth consent screen (External, Testing mode) with both accounts as test users. OAuth client n8n-oauth created with n8n callback URI. Credentials saved in password manager — will load into Coolify env vars when n8n is deployed in Phase 01.
- 2026-04-28 — Task 03 done. Coolify live at https://automation.suasie.co with valid SSL. Cloudflare Tunnel (productivity-prod-01) running; n8n.suasie.co and db.suasie.co protected by Cloudflare Access (email allowlist, 1-month session). Note: used Remote Server (46.62.173.103) in Coolify instead of "This machine" due to host.docker.internal DNS issues on Linux.
