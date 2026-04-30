---
id: 00-07
title: Pocket device setup + Claude Connector smoke test
status: pending
prereqs: []
unblocks: [02-04]
---

# 07 — Pocket setup + Claude Connector smoke test

**Goal:** The Pocket device is paired with Daniel's phone, the Pocket app is recording and syncing, the Pocket Claude Connector is connected to Daniel's Anthropic account, and a test Claude API call with the Pocket MCP enabled successfully retrieves a known test recording.

**Time estimate:** 20–30 min once the device arrives.

## Prereqs

- Pocket device delivered (ordered from heypocket.com)
- Pocket phone app installed (iOS or Android)
- Anthropic API account active (Daniel already has this)

## Steps

### A. Pair the device

1. Charge the Pocket fully (~1 hour first time).
2. Install the Pocket app from the App Store / Play Store.
3. In the app, pair the device via Bluetooth — usually takes <1 minute.
4. Make a 30-second test recording (just talk to it). Wait for it to sync to the cloud (the app shows a sync status).
5. Confirm the test recording appears in the app with a transcript and summary.

### B. Connect the Claude Connector

1. In the Pocket app, find **Settings → Integrations → Claude Connector** (exact path may vary).
2. Authenticate with the Anthropic account Daniel uses for the API. The Pocket app will direct you to an OAuth-style flow at Anthropic.
3. Copy the connector token / credentials surfaced after authorization. Save in Coolify Vault as `POCKET_MCP_TOKEN` (or whatever the connector docs call it).

### C. Smoke test from a Claude API call

The cleanest way to verify is to hit the Anthropic Messages API with the Pocket MCP enabled and ask it to list the test recording.

```bash
curl https://api.anthropic.com/v1/messages \
  -H "x-api-key: $ANTHROPIC_API_KEY" \
  -H "anthropic-version: 2023-06-01" \
  -H "content-type: application/json" \
  -d '{
    "model": "claude-sonnet-4-6",
    "max_tokens": 1024,
    "mcp_servers": [{
      "type": "url",
      "url": "https://mcp.heypocket.com",
      "name": "pocket",
      "authorization_token": "'"$POCKET_MCP_TOKEN"'"
    }],
    "messages": [{
      "role": "user",
      "content": "List my Pocket recordings from the last hour. For each, give me id, started_at, duration, and a one-line summary."
    }]
  }'
```

(Exact MCP server URL and token format depend on Pocket's connector docs — check those when you start. The shape above is what Anthropic's MCP-over-API spec expects.)

### D. Document the integration

After the smoke test passes, add a one-paragraph note to `docs/architecture.md` under "Pocket integration" describing the exact MCP tool calls n8n will use in Phase 02 (e.g. `pocket_list_recordings(since=ISO8601)`, `pocket_get_recording(id=...)`).

## Verify

- [ ] Pocket app shows the test recording with transcript + summary
- [ ] Claude Connector authentication completed
- [ ] `POCKET_MCP_TOKEN` saved in Coolify Vault
- [ ] The smoke-test API call returns the test recording
- [ ] One-paragraph note added to `docs/architecture.md` describing the MCP tools

## Notes

- **If the Pocket Claude Connector isn't actually a hosted MCP server** but is some other shape (e.g., an OAuth2 connector that surfaces in claude.ai's connector list, but not as a programmable MCP) — flag this early. The Phase 02 plan assumes programmable MCP. If it turns out to be claude.ai-only, the fallback is: have Pocket email summaries to a `pocket@YOUR_DOMAIN.tld` alias, watch the inbox via Gmail webhook in n8n.
- **Privacy:** Pocket records continuously when active. Be deliberate about when it's on, especially in confidential meetings (clinics, legal calls, anything HIPAA-adjacent). Build a habit of physically muting / pausing when context demands it.
- **Battery:** the device's battery life is the real-world ceiling on capture. Plan for ~6–8 hour days; charge nightly.
