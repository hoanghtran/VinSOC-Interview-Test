#!/usr/bin/env bash
set -euo pipefail

: "${OAST_DOMAIN:?Set OAST_DOMAIN before running}"

RUN_ID="SOC-$(date -u +%Y%m%dT%H%M%SZ)"
MARKER="HYBRIDSOC-LAB-SYNTHETIC"

whoami
hostname
date -u

echo "Run ID: $RUN_ID"
echo "Marker: $MARKER"

curl -sS --max-time 15 \
    -o /dev/null \
    -w 'HTTP status: %{http_code}\n' \
    "https://${OAST_DOMAIN}/soc-test/${RUN_ID}/${MARKER}"

date -u
