#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   REPO_NAME=my-investment-platform GH_ORG="" PRIVATE=true ./scripts/bootstrap_github.sh
# Requires: git, gh (GitHub CLI), logged in: `gh auth login`

REPO_NAME="${REPO_NAME:-ai-investment-platform}"
GH_ORG="${GH_ORG:-}"          # optional, e.g., 'my-org'
PRIVATE="${PRIVATE:-true}"    # true|false
REMOTE="${REMOTE:-origin}"

if ! command -v gh >/dev/null 2>&1; then
  echo "Error: GitHub CLI 'gh' not found. Install from https://cli.github.com/"; exit 1
fi
if ! command -v git >/dev/null 2>&1; then
  echo "Error: git not found. Install from https://git-scm.com/downloads"; exit 1
fi

# Init repo if needed
if [ ! -d .git ]; then
  git init
  git add .
  git commit -m "chore: bootstrap scaffold"
  git branch -M main
fi

VISIBILITY="--private"
if [ "${PRIVATE}" = "false" ]; then VISIBILITY="--public"; fi

# Create repo via gh and push
set +e
if [ -n "${GH_ORG}" ]; then
  gh repo create "${GH_ORG}/${REPO_NAME}" ${VISIBILITY} --source=. --remote="${REMOTE}" --push
else
  gh repo create "${REPO_NAME}" ${VISIBILITY} --source=. --remote="${REMOTE}" --push
fi
status=$?
set -e

if [ $status -ne 0 ]; then
  echo "Repo may already exist or creation failed; attempting to set remote and push..."
  if [ -n "${GH_ORG}" ]; then
    URL="https://github.com/${GH_ORG}/${REPO_NAME}.git"
  else
    USER=$(gh api user --jq .login)
    URL="https://github.com/${USER}/${REPO_NAME}.git"
  fi
  if ! git remote | grep -q "^${REMOTE}$"; then
    git remote add "${REMOTE}" "${URL}" || true
  fi
  git push -u "${REMOTE}" main
fi

echo "Done. Repository is pushed."
