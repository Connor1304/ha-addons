# Connor's Home Assistant add-ons

Add this repository in Home Assistant: Settings > Add-ons > Add-on Store > ⋮ > Repositories,
then paste `https://github.com/Connor1304/ha-addons`.

## Cloudflare Tunnel (my own)
Runs Cloudflare's official `cloudflared` (copied from the pinned `cloudflare/cloudflared` image).
Paste your tunnel token (Cloudflare Zero Trust > Networks > Tunnels) in the Configuration tab.
The public hostname and target (`http://homeassistant:80`) are set in the Cloudflare dashboard.
