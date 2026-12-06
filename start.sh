#!/bin/bash
set -e

# Render injects RENDER_EXTERNAL_HOSTNAME (e.g. dsh-web-abc.onrender.com).
# DSH needs the browser-visible authority in --trusted-host and --public-url.
HOSTNAME_EXT="${RENDER_EXTERNAL_HOSTNAME:-localhost}"
PUBLIC="https://${HOSTNAME_EXT}/"

echo "DSH web starting with public-url=${PUBLIC} trusted-host=${HOSTNAME_EXT}"

exec dsh --profile web --no-open \
  --host 127.0.0.1 \
  --port "${PORT:-10000}" \
  --public-url "$PUBLIC" \
  --trusted-host "$HOSTNAME_EXT"
