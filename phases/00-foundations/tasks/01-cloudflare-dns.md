---
id: 00-01
title: Cloudflare DNS migration for YOUR_DOMAIN.tld
status: pending
prereqs: []
unblocks: [00-02]
---

# 01 — Cloudflare DNS migration

**Goal:** `YOUR_DOMAIN.tld` DNS is managed at Cloudflare with email (Google Workspace) preserved. Registration stays at Squarespace.

**Status:** Done as of 2026-04-27. Awaiting Cloudflare's green-check confirmation email.

## What was done

1. Snapshotted current Squarespace DNS records (MX + SPF/DKIM/DMARC + any CNAMEs).
2. Signed up for free Cloudflare account; added `YOUR_DOMAIN.tld`.
3. Cloudflare auto-imported existing DNS; verified email-related records came through:
   - MX → `1 smtp.google.com` (Google's modern single-MX setup) — or the legacy 5-record set
   - SPF (TXT root) → `v=spf1 include:_spf.google.com ~all`
   - DKIM (TXT at `google._domainkey`) → key string from Google Admin
   - DMARC (TXT at `_dmarc`) → `v=DMARC1; p=none; rua=mailto:daniel@YOUR_DOMAIN.tld`
4. Email-related records left at **DNS only** (gray cloud) — Cloudflare proxying breaks email.
5. Switched nameservers at Squarespace from Squarespace's to the two Cloudflare-provided ones.

## Verify

- [ ] Cloudflare confirms the zone is active (green check email)
- [ ] `dig YOUR_DOMAIN.tld MX +short` returns the Google MX record
- [ ] Send test email from Gmail to a `YOUR_DOMAIN.tld` address; reply back; both directions work
- [ ] [mxtoolbox.com](https://mxtoolbox.com/SuperTool.aspx) shows MX, SPF, DKIM, DMARC all resolving

## Subdomains to add (deferred to Task 02)

A records pointing at the Hetzner VPS public IP (gray cloud — they'll be moved to Cloudflare Tunnel in Task 03 for the non-public ones):

- `automation.YOUR_DOMAIN.tld`
- `n8n.YOUR_DOMAIN.tld` (will move to Cloudflare Tunnel)
- `db.YOUR_DOMAIN.tld` (will move to Cloudflare Tunnel)
- `wa.YOUR_DOMAIN.tld` (stays as A record, public, Meta webhook)

## Notes

- Domain transfer to Cloudflare Registrar is a future option (~$10–12/yr vs Squarespace's ~$25). 60-day lock applies after registration; not worth doing during Week 0.
- If Daniel ever wants to use `@YOUR_DOMAIN.tld` email *for* the productivity system (e.g., as an alias for Pocket exports), Google Workspace can create aliases free of charge.
