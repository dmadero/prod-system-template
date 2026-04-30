---
id: 00-05
title: Google Cloud project + OAuth for Gmail + Calendar
status: pending
prereqs: []
unblocks: [02-01, 02-02]
---

# 05 — Google Cloud project + OAuth setup

**Goal:** A Google Cloud project with the Gmail API and Calendar API enabled, OAuth consent screen configured, and OAuth client credentials ready for n8n to use. Both `YOUR_PRIMARY_ACCOUNT@gmail.com` and `YOUR_SECONDARY_ACCOUNT@gmail.com` are authorized.

**Time estimate:** 30–45 min.

## Steps

1. Go to [console.cloud.google.com](https://console.cloud.google.com). Sign in with `YOUR_SECONDARY_ACCOUNT@gmail.com` (the workspace admin account — this gives you the option to consent on behalf of the workspace if needed for that account).
2. Create a new project: name `productivity-system`, organization = leave default.
3. **APIs & Services → Library** → enable:
   - Gmail API
   - Google Calendar API
   - (Optional, for later: Google Drive API, Google Tasks API)
4. **APIs & Services → OAuth consent screen.**
   - User type: **External** (workspace internal works only for `@YOUR_SECONDARY_DOMAIN.com` accounts; external lets you add `YOUR_PRIMARY_ACCOUNT@gmail.com` as a test user)
   - App name: `productivity-system`
   - User support email: `YOUR_SECONDARY_ACCOUNT@gmail.com`
   - Developer contact email: `YOUR_SECONDARY_ACCOUNT@gmail.com`
   - Scopes — add these (at minimum):
     - `.../auth/gmail.modify` (read + label, no permanent delete)
     - `.../auth/gmail.send` (for the Phase 06 email-drafting feature; harmless to add now)
     - `.../auth/calendar` (read + write events)
   - **Test users:** add `YOUR_PRIMARY_ACCOUNT@gmail.com` AND `YOUR_SECONDARY_ACCOUNT@gmail.com`. Keeping the app in "Testing" mode is fine — Google allows up to 100 test users without going through verification, which is way more than needed.
5. **APIs & Services → Credentials → Create credentials → OAuth client ID.**
   - Application type: **Web application**
   - Name: `n8n-oauth`
   - Authorized redirect URIs: `https://n8n.YOUR_DOMAIN.tld/rest/oauth2-credential/callback` (this is n8n's standard callback path; we'll come back if it changes when n8n is actually running)
   - Save. Copy the **Client ID** and **Client secret**.
6. Save in Coolify Vault:
   - `GOOGLE_OAUTH_CLIENT_ID`
   - `GOOGLE_OAUTH_CLIENT_SECRET`
   - `GOOGLE_OAUTH_REDIRECT_URI = https://n8n.YOUR_DOMAIN.tld/rest/oauth2-credential/callback`
7. Once n8n is deployed (Phase 01), use these credentials to authorize both Gmail accounts via n8n's Google OAuth2 credential type.

## Verify

- [ ] Project `productivity-system` exists in Google Cloud
- [ ] Gmail API and Calendar API both show **Enabled**
- [ ] OAuth consent screen is published in **Testing** mode with both Gmail addresses as test users
- [ ] OAuth client `n8n-oauth` exists with the correct redirect URI
- [ ] Client ID and secret are saved in Coolify Vault

## Notes

- **Why "Testing" mode is fine:** moving to Production requires Google verification (security review, ~weeks). Testing mode supports up to 100 explicitly listed test users with full functionality. For a personal system with two users, Testing is the correct choice — don't push through verification unnecessarily.
- **Token expiry:** OAuth refresh tokens issued in Testing mode expire after **7 days** by default if the OAuth client is in Testing for an "external" app. Two ways to handle this:
  - Move the OAuth consent screen to **Production** (requires verification — overkill for personal use)
  - Or accept re-authorizing every 7 days as a small chore. Easier: when n8n token-refresh fails, just reauth in n8n's credentials tab.
- **For the Venture B workspace:** if your workspace admin policies block OAuth for unverified apps, you may need to whitelist `productivity-system` in the Workspace admin console under **Security → API controls → App access control → Manage Third-Party App Access**.
