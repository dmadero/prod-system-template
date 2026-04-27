# Phase 04 — Automation loop (MVP target)

**Outcome:** The system runs *itself* on a daily cycle. Daniel gets briefed, nudged, and reviewed without prompting it.

**This is the MVP.** When this phase's DoD is met, the build is shipped — Phase 05 hardens, Phase 06 expands.

**Dates:** 2026-05-25 → 2026-05-31

## Definition of done (hard cutoff)

- [ ] Three days running where Daniel receives briefing + meeting follow-ups + evening review without manual triggers
- [ ] At least one weekly review delivered
- [ ] All cron workflows + Phase 03 capability handlers exported to `workflows/` and committed
- [ ] iOS Shortcuts installed on Daniel's phone and tested
- [ ] Daniel has used the system for a full workday relying only on phone/iPad and it didn't break

## Risk

Notification fatigue. Mitigation: tunable quiet hours from the start; briefing arrives only on weekdays.

## Tasks (outline)

- `01-morning-briefing.md` — 07:00 cron: calendar + top tasks + waiting-on
- `02-meeting-followup.md` — T+15 after each calendar event ends
- `03-evening-review.md` — 18:00 cron
- `04-weekly-review.md` — Sunday 17:00
- `05-ios-shortcuts.md` — Quick task / What's next / Brief me
