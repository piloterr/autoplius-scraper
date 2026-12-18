#!/usr/bin/env bash
# Autoplius Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/autoplius/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://en.autoplius.lt/ads/toyota-c-hr-1-8-l-off-road-crossover-2018-gasoline-electricity-33431326.html
