ARG BUILD_FROM=ghcr.io/home-assistant/aarch64-base:latest

# Cloudflare's own official image, pinned to a release. Bump this tag to update.
FROM cloudflare/cloudflared:2026.12.0 AS cloudflared

FROM ${BUILD_FROM}

# cloudflared is a single static binary, so we just copy it out of the official image.
COPY --from=cloudflared /usr/local/bin/cloudflared /usr/local/bin/cloudflared
COPY run.sh /run.sh
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
