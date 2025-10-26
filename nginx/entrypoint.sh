#!/bin/sh
set -e

# Render template
envsubst '$ACTIVE_POOL $RELEASE_ID_BLUE $RELEASE_ID_GREEN' \
  < /etc/nginx/nginx.template.conf > /etc/nginx/nginx.conf

# Start nginx
nginx -g 'daemon off;' &

# Wait to watch for SIGHUP or manual reloads (simple approach)
while true; do
  sleep 5
done