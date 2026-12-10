# Connor's Home Assistant add-ons

Add this repository in Home Assistant: Settings > Add-ons > Add-on Store > ⋮ > Repositories,
then paste `https://github.com/Connor1304/ha-addons`.

## Cloudflare Tunnel (my own)
Runs Cloudflare's official `cloudflared` (copied from the pinned `cloudflare/cloudflared` image).
- `tunnel_token` set: runs your named tunnel from Cloudflare Zero Trust.
- `tunnel_token` empty: runs a temporary quick tunnel; the `trycloudflare.com` address is in the log.
