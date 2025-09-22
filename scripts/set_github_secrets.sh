#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./scripts/set_github_secrets.sh <owner> <repo> .github-secrets.env
# Requires: gh CLI. The env file should be KEY=VALUE per line.

OWNER="${1:-}"
REPO="${2:-}"
FILE="${3:-.github-secrets.env}"

if [ -z "$OWNER" ] || [ -z "$REPO" ]; then
  echo "Usage: $0 <owner> <repo> [env-file]"; exit 1
fi
if [ ! -f "$FILE" ]; then
  echo "Secrets file not found: $FILE"; exit 1
fi

while IFS='=' read -r key val; do
  # skip comments/blank
  [[ -z "${key}" || "${key}" =~ ^# ]] && continue
  # trim quotes
  val="${val%"}"; val="${val#"}"; val="${val%'}"; val="${val#'}"
  echo "Setting secret: ${key}"
  gh secret set "${key}" --repo "${OWNER}/${REPO}" --body "${val}"
done < "$FILE"

echo "All secrets set for ${OWNER}/${REPO}."
