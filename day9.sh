#!/bin/bash

# Day 9: DevOps Helper Script
# Use Git and deployment-related checks in a reusable script.

set -euo pipefail

branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null || echo "no-git")

echo "Current Git branch: $branch"

if [ -n "$(git status --porcelain 2>/dev/null)" ]; then
  echo "Uncommitted changes detected"
else
  echo "Working tree is clean"
fi

echo
echo "Recommended command to deploy this branch:"
echo "  ./deploy.sh --branch $branch"
