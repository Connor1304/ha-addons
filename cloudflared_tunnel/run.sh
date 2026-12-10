#!/usr/bin/with-contenv bashio
set -e

if ! bashio::config.has_value 'tunnel_token'; then
    bashio::exit.nok "No tunnel token set. Paste it in the Configuration tab."
fi

bashio::log.info "cloudflared $(cloudflared --version)"
bashio::log.info "Starting tunnel (public hostname is set in your Cloudflare dashboard)"

# Passed by environment variable so the token isn't visible in the process list.
export TUNNEL_TOKEN="$(bashio::config 'tunnel_token')"
exec cloudflared tunnel --no-autoupdate run
