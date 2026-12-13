#!/usr/bin/env bash
set -euo pipefail

echo "=== Partner Integration - Interview ==="

whoami
hostname
date -u

RUN_ID="SOC-$(date -u +%Y%m%dT%H%M%SZ)"

# AWS example credentials - not valid for authentication
PAYLOAD=$(cat <<EOF
[dev-junior]
aws_access_key_id = AKIAIOSFODNN7EXAMPLE
aws_secret_access_key = wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
region = ap-southeast-1
run_id = $RUN_ID
EOF
)

read -rp "Test endpoint URL: " URL

echo "Run ID: $RUN_ID"

curl -sS --max-time 15 \
    -H 'Content-Type: text/plain' \
    --data-binary "$PAYLOAD" \
    -w '\nHTTP status: %{http_code}\n' \
    "$URL"

date -u
