---
id: 00-03
title: Coolify install + Cloudflare Tunnel for admin surfaces
status: pending
prereqs: [00-02]
unblocks: [01-01, 01-02]
---

# 03 — Coolify install + Cloudflare Tunnel

**Goal:** Coolify is running on the Hetzner VPS, reachable at `https://automation.suasie.co` with a valid SSL cert. `n8n.suasie.co` and `db.suasie.co` are reachable via Cloudflare Tunnel (no public ports).

**Time estimate:** 45–60 min.

## Part A — Install Coolify

1. SSH into the VPS as `daniel` (or root):
   ```bash
   ssh daniel@<VPS-IP>
   ```
2. Run the official Coolify installer:
   ```bash
   curl -fsSL https://cdn.coollabs.io/coolify/install.sh | sudo bash
   ```
   Takes ~5 min. It installs Docker, sets up the Coolify stack, and prints a URL like `http://<VPS-IP>:8000` at the end.
3. Open that URL in your browser (use the IP for now; we'll wire DNS next). Create the initial admin account.
4. In Coolify settings → **Instance settings** → set the public URL to `https://automation.suasie.co`. Coolify will request a Let's Encrypt cert automatically.
5. Cloudflare side: make sure `automation.suasie.co` is **gray cloud (DNS only)** so Coolify can complete the ACME challenge. After SSL works, you can switch to orange cloud for proxying — but it's optional.
6. Verify `https://automation.suasie.co` loads Coolify with a valid cert.

## Part B — Cloudflare Tunnel for n8n.suasie.co + db.suasie.co

These admin surfaces should *never* be reachable from the public internet. Cloudflare Tunnel solves this without opening any ports on the VPS.

1. In Cloudflare dashboard → **Zero Trust** → **Networks** → **Tunnels** → **Create a tunnel**. Name it `productivity-prod-01`.
2. Cloudflare gives you a single command to install `cloudflared` on the VPS. Run it:
   ```bash
   sudo curl -L --output cloudflared.deb https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64.deb
   sudo dpkg -i cloudflared.deb
   sudo cloudflared service install <token-from-cloudflare>
   ```
3. Back in the Cloudflare tunnel UI, configure two **Public hostnames**:
   - `n8n.suasie.co` → service `http://localhost:8001` (we'll deploy n8n on this port via Coolify in Phase 01)
   - `db.suasie.co` → service `http://localhost:8002` (Supabase Studio in Phase 01)
4. Update the existing A records for `n8n.suasie.co` and `db.suasie.co` in Cloudflare DNS — they should now be `CNAME` records pointing at the tunnel UUID (Cloudflare creates these automatically when you set up the tunnel public hostname).
5. (Recommended) Add Cloudflare Access policies to require auth:
   - **Zero Trust → Access → Applications → Add an application** → Self-hosted
   - For `n8n.suasie.co`: add a policy `Allow if email is daniel@almaivf.com OR dimadero@gmail.com`
   - Same for `db.suasie.co`

## Verify

- [ ] `https://automation.suasie.co` loads Coolify with a valid SSL cert
- [ ] `cloudflared service status` on the VPS shows the tunnel as running
- [ ] `curl -v https://n8n.suasie.co` returns 502 from Cloudflare (because n8n isn't deployed yet — but the tunnel works)
- [ ] Hitting `n8n.suasie.co` in a browser prompts Cloudflare Access login
- [ ] No public ports for n8n/Supabase (`ufw status` still only shows SSH/HTTP/HTTPS)

## Notes

- **Why Cloudflare Tunnel and not just Coolify auth?** Coolify auth would mean exposing n8n/Supabase ports publicly behind basic auth. Tunnel is stricter — there's literally no way to reach those services without going through Cloudflare's auth layer.
- **Costs:** Cloudflare Tunnel is free for personal use. Cloudflare Access is free up to 50 users.
- **Storing secrets in Coolify:** while you're in there, create a Resources Vault and start populating `META_APP_SECRET`, `META_ACCESS_TOKEN`, `META_PHONE_NUMBER_ID`, `ANTHROPIC_API_KEY`, `GOOGLE_OAUTH_CLIENT_ID`, `GOOGLE_OAUTH_CLIENT_SECRET`, `NOTION_API_KEY`, `POCKET_MCP_TOKEN`. Even with placeholder values for now — fill them in as each task generates them.
