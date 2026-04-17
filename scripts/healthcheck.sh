#!/usr/bin/env bash
set -euo pipefail

URL=${HEALTHCHECK_URL:-"http://localhost:8000/index.html"}

echo "Running healthcheck against ${URL}..."

if curl -fsS "${URL}" >/dev/null 2>&1; then
  echo "Service is healthy."
  exit 0
else
  echo "Service is UNHEALTHY."
  exit 1
fi
