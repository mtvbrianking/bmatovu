#!/usr/bin/env bash
# Build, upload and check https://bmatovu.com.
set -euo pipefail
cd "$(dirname "$0")/.."

HOST="${HOST:-droplet-01}"
REMOTE="${REMOTE:-/var/www/bmatovu/public/}"
URL="${URL:-https://bmatovu.com}"

npm run build
rsync -az --delete public/ "$HOST:$REMOTE"

headers="$(curl -fsSI -H 'Accept-Encoding: gzip' "$URL/")"
grep -qi '^content-encoding: gzip' <<<"$headers" || { echo "Not compressed"; exit 1; }
grep -qi '^cache-control: public, max-age=300' <<<"$headers" || { echo "Wrong cache header"; exit 1; }
curl -fsSI "$URL/og.png" | grep -qi '^content-type: image/png' || { echo "og.png is missing"; exit 1; }
curl -fsSI "$URL/fonts/patrick-hand.woff2" | grep -qi 'immutable' || { echo "Fonts are not cached"; exit 1; }
echo "Deployed: $URL"
