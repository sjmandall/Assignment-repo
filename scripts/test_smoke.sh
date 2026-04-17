#!/usr/bin/env bash
set -euo pipefail

BASE_URL=${SMOKE_BASE_URL:-"http://localhost:8000"}

echo "Running smoke tests against ${BASE_URL}..."

failures=0

check_endpoint() {
  local path="$1"
  local url="${BASE_URL}${path}"
  echo "Checking ${url}..."
  if curl -fsS -o /dev/null -w "%{http_code}" "${url}" | grep -q "^200$"; then
    echo "PASS: ${path} returned HTTP 200"
  else
    echo "FAIL: ${path} did not return HTTP 200"
    failures=$((failures+1))
  fi
}

check_endpoint "/index.html"
check_endpoint "/about.html"

if [ "${failures}" -eq 0 ]; then
  echo "Smoke tests PASSED."
  exit 0
else
  echo "Smoke tests FAILED with ${failures} failing endpoint(s)."
  exit 1
fi
