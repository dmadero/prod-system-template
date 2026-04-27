# Runbook — Rotate API keys

**Goal:** Rotate any single API key without downtime. Status: stub. Filled in during Phase 05.

## Keys in scope

- `META_ACCESS_TOKEN` (system user token, no expiration; rotate annually or on suspicion)
- `META_APP_SECRET`
- `META_WEBHOOK_VERIFY_TOKEN`
- `ANTHROPIC_API_KEY`
- `GOOGLE_OAUTH_CLIENT_SECRET` (rotates with token expiry)
- `NOTION_API_KEY`
- `POCKET_MCP_TOKEN`
- Cloudflare API token
- Hetzner Cloud API token
- Backblaze B2 application key

## General rotation procedure

1. **Generate the new value** at the provider.
2. **Update Coolify Vault** with the new value (keep the old name).
3. **Restart the affected service(s)** so they reload the secret.
4. **Smoke test** that the corresponding workflow still runs.
5. **Revoke the old value** at the provider.

## Per-key notes

- **Meta:** rotating `META_ACCESS_TOKEN` requires regenerating the system user token in Business Suite; the WhatsApp webhook keeps working since the `app_secret` is a separate key.
- **Anthropic:** new keys can be created from the console; activate the new one in Coolify, then revoke the old.
- **Google OAuth:** changing `GOOGLE_OAUTH_CLIENT_SECRET` invalidates ALL existing refresh tokens. Plan to re-authorize both Gmail accounts in n8n credentials right after.
