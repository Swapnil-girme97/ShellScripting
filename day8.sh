#!/bin/bash

# Day 8: System and Network Checks
# Gather system metrics and test a remote service.

set -euo pipefail

echo "=== System Information ==="
uname -a

if command -v df >/dev/null 2>&1; then
  echo
  df -h | head -n 5
fi

if command -v free >/dev/null 2>&1; then
  echo
  free -h
fi

TARGET_HOST="google.com"
TARGET_PORT=80

echo
if command -v nc >/dev/null 2>&1; then
  if nc -z "$TARGET_HOST" "$TARGET_PORT"; then
    echo "Port $TARGET_PORT is open on $TARGET_HOST"
  else
    echo "Port $TARGET_PORT is closed or unreachable on $TARGET_HOST"
  fi
else
  echo "nc not installed; skipping port check"
fi
