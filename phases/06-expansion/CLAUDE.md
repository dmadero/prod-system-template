# Phase 06 — Expansion (optional)

**Outcome:** Either the system has gained new capabilities Daniel cares about, or this week was used as buffer to absorb slips from earlier phases.

**Dates:** 2026-06-08 → 2026-06-14

Only enter this phase if Phases 00–05 actually shipped on time.

## Candidate themes (pick one or two, not all)

- **Trusted-circle WhatsApp capture (Bucket A from the WhatsApp scope discussion).** Erin / EA / co-founders can drop tasks into Daniel's queue. Implemented via a `whatsapp_users` table with explicit permission scopes.
- **Cross-venture tagging UX.** Auto-tag every captured artifact with a venture; expose a per-venture dashboard in Notion.
- **Smart prioritization.** Re-rank `tasks` daily using deadline + venture + last-touch + meeting context. Surface the top 5 in the briefing.
- **Email drafting.** WhatsApp "draft a reply to the last email from X saying Y" → Claude drafts → Daniel confirms → sent via Gmail API.
- **Calendar event creation.** "Schedule 30 min with Antonio next week about the lab licensing thing" → finds slot → sends invite.
- **Note-device deep integration.** If Pocket integration was thin in Phase 02, deepen it here.

## Definition of done

Whatever theme(s) Daniel picks, the chosen feature(s) have:

- [ ] A task file in this phase's `tasks/` describing the work
- [ ] Workflow exports committed to `workflows/`
- [ ] A 1-week soak in production without breaking
- [ ] A note in `notes.md` reflecting on whether it was worth the effort

## Risk

Picking too many themes. Limit to 1–2.
