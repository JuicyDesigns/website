#!/usr/bin/env bash
# check-core-update-fixes.sh - verify the January 2027 core update fix pack is live.
# USAGE: ./scripts/check-core-update-fixes.sh [origin]
set -uo pipefail
ORIGIN="${1:-https://www.juicydesigns.co.za}"
DIR="$(cd "$(dirname "$0")/../fixes/january-2027-core-update" && pwd)"
FAIL=0
echo "== 410 Gone"
grep -v '^#' "$DIR/remove-410.txt" | while read -r p; do
  [ -z "$p" ] && continue
  code=$(curl -s -o /dev/null -w '%{http_code}' "$ORIGIN$p")
  [ "$code" = "410" ] && echo "ok   $code $p" || echo "FAIL $code $p"
done
echo "== noindex header"
grep -v '^#' "$DIR/noindex-agency-lists.txt" | while read -r p; do
  [ -z "$p" ] && continue
  h=$(curl -sI "$ORIGIN$p" | tr -d '\r' | grep -i '^x-robots-tag' || true)
  echo "$h" | grep -qi noindex && echo "ok   $p" || echo "FAIL $p (no noindex header)"
done
echo "== review claim gone (sample)"
for p in /blog/coza-vs-com/ /blog/facebook-ads-cost-south-africa/ /blog/top-brands-in-south-africa/; do
  if curl -s "$ORIGIN$p" | grep -q '214 Google reviews'; then echo "FAIL $p still says 214 Google reviews"; else echo "ok   $p"; fi
done
