# Phase 03 — WhatsApp brain

**Outcome:** Daniel can WhatsApp the system from his phone and get useful answers, add tasks, and capture voice memos. Intent routing, capability handlers, voice support, and conversation memory are all working.

**Dates:** 2026-05-18 → 2026-05-24

## Definition of done

- [ ] Send "what are my open tasks for Venture B?" → correct, formatted list
- [ ] Send a voice memo "remind me to call Antonio Tuesday" → parsed, confirmed, stored
- [ ] Ask "what did I commit to in the Antonio call?" → cites the meeting note and lists action items
- [ ] All inbound + outbound messages logged in `messages`
- [ ] Webhook signature verification working for every inbound message
- [ ] Conversation memory: recent N turns included as context for the LLM

## Risk

Meta Business verification not yet through. Fall back: deploy WAHA on the VPS and point the same n8n webhook handlers at it (the message shape is similar enough that handlers can be reused with a thin adapter). Migrate to Meta when verification clears.

## Tasks (outline)

- `01-meta-webhook.md` — the n8n public webhook at `wa.YOUR_DOMAIN.tld/webhook`, signature verification
- `02-intent-router.md` — Claude classifier with the intent enum
- `03-capability-handlers.md` — one handler per intent
- `04-voice-memo.md` — Whisper transcription + routing
- `05-conversation-memory.md` — sessions + context windows

## Phase scope reminder

**Phase 1 of WhatsApp = Daniel only.** No third-party traffic, no group chats, no replying on his behalf. Trusted-circle capture (Bucket A) is *Phase 2 (post-MVP)* and lives in `phases/06-expansion/` if Daniel chooses it.
