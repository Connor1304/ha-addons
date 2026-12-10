#!/usr/bin/with-contenv bashio
set -e

bashio::log.info "cloudflared $(cloudflared --version)"

if bashio::config.has_value 'tunnel_token'; then
    bashio::log.info "Starting named tunnel (address set in your Cloudflare dashboard)"
    # Passed by environment variable so the token isn't visible in the process list.
    export TUNNEL_TOKEN="$(bashio::config 'tunnel_token')"
    exec cloudflared tunnel --no-autoupdate run
else
    URL="$(bashio::config 'quick_tunnel_url')"
    bashio::log.warning "No token set: starting a QUICK tunnel to ${URL}"
    bashio::log.warning "Look for the https://....trycloudflare.com address below. It changes every restart."
    exec cloudflared tunnel --no-autoupdate --url "${URL}"
fi
