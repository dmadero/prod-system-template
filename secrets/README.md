# Secrets

> **No actual secrets live in this repo.** This is a directory of pointers.

All real secret values live in **Coolify Vault** on the production VPS, accessible via the Coolify dashboard at `https://automation.YOUR_DOMAIN.tld`.

## Why a directory and not a `.env.example`?

A `.env.example` would still tempt someone to copy it to `.env` locally and put real values in. Coolify Vault is the only place real values exist, and that's a feature.

## The catalog

When workflows reference these names, Coolify substitutes the live values at runtime.

### Hosting + infrastructure
- `HETZNER_API_TOKEN` — for VM management (rarely needed once running)
- `CLOUDFLARE_API_TOKEN` — for DNS automation (rarely needed)
- `BACKBLAZE_B2_KEY_ID` + `BACKBLAZE_B2_APP_KEY` — backup storage

### LLM
- `ANTHROPIC_API_KEY` — Claude API for extraction, intent routing, conversation
- `OPENAI_API_KEY` — Whisper for audio transcription (or use Anthropic-hosted alternative if added)

### Pocket
- `POCKET_MCP_TOKEN` — auth token for the Pocket Claude Connector

### WhatsApp (Meta)
- `META_APP_ID`
- `META_APP_SECRET`
- `META_ACCESS_TOKEN` — system-user permanent token
- `META_PHONE_NUMBER_ID`
- `META_WHATSAPP_BUSINESS_ACCOUNT_ID`
- `META_WEBHOOK_VERIFY_TOKEN` — your random string for webhook verification

### Google
- `GOOGLE_OAUTH_CLIENT_ID`
- `GOOGLE_OAUTH_CLIENT_SECRET`
- `GOOGLE_OAUTH_REDIRECT_URI`

### Notion
- `NOTION_API_KEY` — internal integration token
- `NOTION_TASKS_DB_ID` — canonical Tasks DB (resolved in Phase 01)
- `NOTION_MEETINGS_DB_ID` — AI Meeting Notes DB (`b061e518-c93a-82e0-aac8-812ba86a5819`)

### Database
- `DATABASE_URL` — Supabase Postgres connection string (auto-provisioned by Coolify)

## Backup of secrets

The Coolify Vault is itself backed up by Hetzner's automated VM snapshots. For higher safety, periodically export the Vault to an `age`-encrypted file kept in iCloud or a password manager. The encryption key for that backup is the only secret kept off-VPS — store it in 1Password / Bitwarden.
