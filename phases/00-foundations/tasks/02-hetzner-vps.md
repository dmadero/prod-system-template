---
id: 00-02
title: Hetzner CX22 VPS provisioning
status: pending
prereqs: [00-01]
unblocks: [00-03]
---

# 02 — Hetzner CX22 VPS provisioning

**Goal:** A CX22 VPS at Hetzner running Ubuntu 24.04, reachable via SSH, with the four `YOUR_DOMAIN.tld` subdomains pointing at its public IP.

**Time estimate:** 20–30 min.

## Steps

1. **Sign up at hetzner.com/cloud.** Use Daniel's email; complete the email + ID verification (Hetzner verifies for fraud reasons; for personal use a passport scan is sufficient).
2. **Create a new project.** Call it `productivity-system`.
3. **Generate an SSH key locally** (if you don't already have one):
   ```bash
   ssh-keygen -t ed25519 -C "daniel@YOUR_DOMAIN.tld" -f ~/.ssh/hetzner_productivity
   ```
   Add the public key (`~/.ssh/hetzner_productivity.pub`) to the project's SSH keys list in the Hetzner console.
4. **Create the server.**
   - Location: **Helsinki (hel1)** — closest EU datacenter, good latency to most providers
   - Image: **Ubuntu 24.04**
   - Type: **CX22** (€4.51/mo, 2 vCPU / 4 GB RAM / 40 GB SSD)
   - Networking: IPv4 + IPv6
   - SSH key: the one you just added
   - Name: `productivity-prod-01`
5. **Note the public IP** when the VM finishes provisioning (~30 sec).
6. **Configure DNS in Cloudflare.** Add four A records for `YOUR_DOMAIN.tld`, all pointing at the VPS IP:
   - `automation` (gray cloud — Coolify needs to handle SSL itself for setup; can switch to orange after)
   - `n8n` (gray cloud — will move to Cloudflare Tunnel in Task 03)
   - `db` (gray cloud — will move to Cloudflare Tunnel in Task 03)
   - `wa` (gray cloud — must stay direct for the Meta webhook)
7. **First SSH and patch.**
   ```bash
   ssh -i ~/.ssh/hetzner_productivity root@<VPS-IP>
   apt update && apt upgrade -y
   apt install -y ufw fail2ban
   ufw allow OpenSSH
   ufw allow http
   ufw allow https
   ufw enable
   reboot
   ```
8. **Optional but recommended: create a non-root user.**
   ```bash
   adduser daniel
   usermod -aG sudo daniel
   mkdir /home/daniel/.ssh && cp /root/.ssh/authorized_keys /home/daniel/.ssh/
   chown -R daniel:daniel /home/daniel/.ssh
   chmod 700 /home/daniel/.ssh && chmod 600 /home/daniel/.ssh/authorized_keys
   ```
   Then disable root SSH in `/etc/ssh/sshd_config` (`PermitRootLogin no`) and `systemctl restart sshd`.

## Verify

- [ ] `ssh daniel@<VPS-IP>` (or root if you skipped step 8) connects
- [ ] `dig automation.YOUR_DOMAIN.tld +short` returns the VPS IP
- [ ] `dig n8n.YOUR_DOMAIN.tld +short`, `db.YOUR_DOMAIN.tld +short`, `wa.YOUR_DOMAIN.tld +short` all return the VPS IP
- [ ] System reports `Ubuntu 24.04 LTS` and `apt list --upgradable` is empty
- [ ] `ufw status` shows OpenSSH, HTTP, HTTPS allowed

## Notes

- **Why Helsinki:** Hetzner's hel1 has lowest latency to Anthropic's API (us-east) of the EU options, plus EU data jurisdiction.
- **Why CX22 not CX21 or CX32:** CX22 is the new ARM-architecture line (Ampere CPUs) — better price/perf than the older AMD CX21. CX32 is overkill for the MVP; can resize later in-place.
- **Backups:** enable Hetzner's automated backup feature (€0.90/mo, 20% surcharge — keeps 7 daily snapshots). Worth it.
- **Cost:** ~€5.40/mo with backups enabled.
