#!/usr/bin/env bash
# NOS Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/nos/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://nos.nl/artikel/2645577-zeker-twee-doden-na-instorten-wooncomplex-in-leverkusen-ravage-in-woonwijk
