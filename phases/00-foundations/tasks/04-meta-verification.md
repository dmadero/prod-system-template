---
id: 00-04
title: Meta Business verification + WhatsApp Business Account setup
status: pending
prereqs: []
unblocks: [03-01]
---

# 04 — Meta Business verification + WhatsApp Business setup

**Goal:** A verified Meta Business with a WhatsApp Business Account, the dedicated phone number registered, and a permanent system-user access token in Coolify. Webhook URL `https://wa.YOUR_DOMAIN.tld/webhook` registered.

**Time estimate:** 1–2 hours active work; 2–5 business days waiting for verification.

**Critical:** start this **on Day 1** of Phase 00. The verification wait is the longest pole in this phase.

## Steps

### A. Meta Business Suite

1. Go to [business.facebook.com](https://business.facebook.com). Sign in with Daniel's Facebook account (or create a fresh one tied to `YOUR_SECONDARY_ACCOUNT@gmail.com`).
2. Create a Meta Business — name it something stable like `Madero Productivity` (this is for the personal system; if Daniel later wants a separate Meta Business for Venture B or the clinic, do that as a sibling).
3. Settings → **Business Info** → Add the business details (legal name, address, etc.). Use Venture B's incorporation details if Daniel wants to use the entity, or a personal sole-proprietor setup if simpler.
4. Settings → **Business Verification** → submit. Required documents typically:
   - Certificate of incorporation OR sole-proprietor business registration
   - Utility bill or bank statement showing the business address
   - Tax ID
5. Submit the verification. Meta emails when approved (2–5 business days, can stretch to 2 weeks).

### B. While verification is pending — create the Meta App

You don't need to wait for verification to do this part. You just can't go to production without it.

1. [developers.facebook.com](https://developers.facebook.com) → **My Apps** → **Create app**.
2. App type: **Business**. Name: `productivity-whatsapp`. Connect it to the Meta Business from step A.
3. From the app dashboard, **Add Product → WhatsApp**. Click "Set up".
4. WhatsApp → **API Setup** page. You'll see:
   - A **temporary access token** (24 hours — useful for initial smoke testing)
   - A **test phone number** Meta provides for sandbox testing
   - A **business phone number** field — leave empty for now; you'll add the real number after verification

### C. Add and verify Daniel's dedicated phone number

After Meta Business verification clears:

1. WhatsApp → **API Setup** → **Add phone number**. Enter the dedicated number (the one not on personal WhatsApp).
2. Verify by SMS or voice call. The phone number can't have an active personal WhatsApp account on it — Meta will block the registration if it does. (If Daniel still has a personal account on that number, he'd need to delete it from WhatsApp settings first; one-way migration.)
3. Set the WhatsApp Business display name. Approval takes ~1 day.

### D. Generate a permanent access token

The temporary token expires every 24 hours; for production you need a permanent one.

1. Meta Business Suite → **System Users** → **Add** → name: `productivity-system`. Role: **Admin** for the WhatsApp Business Account.
2. Generate a token for that system user. Permissions: `whatsapp_business_messaging`, `whatsapp_business_management`. Set expiration to **Never**.
3. Copy the token — you only see it once. Save it in Coolify Vault as `META_ACCESS_TOKEN`.

### E. Configure the webhook (after Task 03 finishes)

1. In the Meta App dashboard → **WhatsApp → Configuration** → **Webhook**.
2. Callback URL: `https://wa.YOUR_DOMAIN.tld/webhook`
3. Verify token: a long random string you generate (e.g. `openssl rand -hex 32`). Save in Coolify Vault as `META_WEBHOOK_VERIFY_TOKEN`.
4. Subscribe to fields: `messages`, `message_status`, `messaging_postbacks`.
5. The webhook won't successfully verify until the n8n endpoint is built in Phase 03 — that's expected. Come back to this step at the start of Phase 03.

### F. Note the configuration values

Save in Coolify Vault:
- `META_APP_ID` — from the app dashboard
- `META_APP_SECRET` — from the app dashboard's Basic settings
- `META_ACCESS_TOKEN` — the permanent system-user token
- `META_PHONE_NUMBER_ID` — from API Setup, after registering the number
- `META_WHATSAPP_BUSINESS_ACCOUNT_ID` — from API Setup
- `META_WEBHOOK_VERIFY_TOKEN` — your random string

## Verify

- [ ] Meta Business verification submitted (you'll see "In review" in the dashboard)
- [ ] Meta App `productivity-whatsapp` created and linked to the Business
- [ ] Test phone number works (you can send a test message via the API Setup page)

After verification clears (probably during Phase 01 or 02):

- [ ] Real phone number registered and display name approved
- [ ] Permanent system-user access token generated and saved in Coolify
- [ ] All six secret values listed in step F are populated

## Notes

- **If Meta verification stalls more than a week** — fall back to WAHA self-hosted on the VPS so the WhatsApp brain in Phase 03 can be built end-to-end. The webhook handlers are similar enough that swapping is a thin adapter.
- **Cost:** Meta Cloud API is free for first 1,000 service conversations/month (initiated by the user) — well above Daniel's expected volume. Marketing/utility template messages are paid (~$0.01–0.04 per conversation depending on country).
- **Country code:** Mexico is `+52`. Make sure the dedicated number's country matches the Meta Business address you used in verification — mismatches trigger manual review.
