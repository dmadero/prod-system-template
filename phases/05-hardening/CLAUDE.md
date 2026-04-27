# Phase 05 — Hardening

**Outcome:** The system survives a six-month vacation, a tool swap, or a hardware migration.

**Dates:** 2026-06-01 → 2026-06-07

This week is *not* about new capabilities. It's about backups, switch tests, and runbooks.

## Definition of done

- [ ] Database successfully restored from a backup into a clean VM
- [ ] One component (suggested: WhatsApp) has been swapped to its alternative (WAHA) and back — proves the fallback is real
- [ ] All four runbooks exist and a stranger could follow them:
  - [ ] `runbooks/bring-up-from-zero.md` (the Hetzner → Mac mini migration playbook)
  - [ ] `runbooks/rotate-keys.md`
  - [ ] `runbooks/restore-from-backup.md`
  - [ ] `runbooks/add-new-capture-source.md`
- [ ] Cost dashboard shows last 30 days of spend (Hetzner, Meta, Anthropic, Backblaze, registrar)
- [ ] Open Questions list cleaned up — every item moved to a tracked task or closed as deferred

## Risk

Scope creep into new features. Strict rule: nothing new this week.

## Tasks (outline)

- `01-backups.md` — daily pg_dump → Backblaze B2; weekly object snapshots; monthly Hetzner full-VM
- `02-switch-test.md` — stand up WAHA in parallel; route 10% of traffic; verify
- `03-runbooks.md` — write all four
- `04-cost-dashboard.md` — Notion page tracking monthly spend
- `05-local-llm-eval.md` — optional: Ollama with Llama 3.1 70B; compare extraction quality on 20 sample meetings
