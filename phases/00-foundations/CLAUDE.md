# Phase 00 — Foundations

**Outcome:** Hosting and accounts ready; you can deploy a Docker container with one click and reach it via HTTPS at `YOUR_DOMAIN.tld`. Long-running approvals (Meta Business verification, Google OAuth) are submitted and pending in the background.

**Dates:** 2026-04-27 → 2026-05-03

## Definition of done

- [ ] Cloudflare DNS for `YOUR_DOMAIN.tld` is live; email round-trip verified
- [ ] Hetzner CX22 provisioned; SSH working; system patched
- [ ] Coolify installed; `https://automation.YOUR_DOMAIN.tld` resolves with valid cert
- [ ] All planned API keys exist and are stored in Coolify secrets
- [ ] Meta Business verification submitted; WhatsApp Business Account + phone number registered; permanent access token generated
- [ ] Google Cloud project exists with both Gmail accounts authorized via OAuth
- [ ] Private GitHub or Codeberg repo exists with this scaffold pushed to it
- [ ] Pocket Claude Connector connected; a test query returns the test recording

## Risk

Meta Business verification typically takes 2–5 business days but can stretch. Submit on Day 1. The fallback if it stalls is to deploy WAHA on the VPS in Phase 01 so the WhatsApp brain can be built end-to-end before Meta is approved.

## How to work this phase

Tasks are numbered in the order they should be executed. Some can run in parallel (e.g., Meta verification submission can start while Hetzner is being provisioned), but task `02-hetzner-vps` blocks `03-coolify-install` blocks most of the rest.

Use `/start-task <task-name>` to load a task and create a TodoList from its steps.
