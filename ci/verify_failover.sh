#!/usr/bin/env bash
set -euo pipefail

BASE=http://localhost:8080/version
BLUE_CHAOS=http://localhost:8081/chaos/start?mode=error
LOOP_SECONDS=10
END=$(( $(date +%s) + LOOP_SECONDS ))
non_200=0
green_count=0
total=0

# baseline check (should be blue)
resp=$(curl -s -D - $BASE -o /dev/null)
# (You can parse header X-App-Pool here)
echo "Baseline check: $resp"

# start chaos on blue
curl -s -X POST "$BLUE_CHAOS"

while [ $(date +%s) -lt $END ]; do
  http_status=$(curl -s -o /dev/null -w "%{http_code}" $BASE)
  pool=$(curl -s -I $BASE | grep -i X-App-Pool | awk '{print $2}' | tr -d '\r')
  total=$((total+1))
  if [ "$http_status" -ne 200 ]; then
    non_200=$((non_200+1))
  fi
  if [ "$pool" = "green" ]; then
    green_count=$((green_count+1))
  fi
  sleep 0.2
done

echo "total=$total green=$green_count non_200=$non_200"
# pass conditions
if [ "$non_200" -ne 0 ]; then
  echo "FAIL: Non-200 responses found"
  exit 1
fi
if [ $green_count -lt $((total*95/100)) ]; then
  echo "FAIL: less than 95% responses were green"
  exit 1
fi

echo "PASS"