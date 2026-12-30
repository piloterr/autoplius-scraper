#!/usr/bin/env bash
# Autoplius Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/autoplius/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://en.autoplius.lt/ads/volvo-v90-2-0-l-wagon-2017-diesel-33438794.html
