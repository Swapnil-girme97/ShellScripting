#!/bin/bash

# Day 5: Arguments, I/O, and Error Handling
# Learn how to consume script parameters and handle failures.

set -euo pipefail

usage() {
  echo "Usage: $0 <name>"
  exit 1
}

if [ "$#" -ne 1 ]; then
  usage
fi

NAME="$1"

echo "Hello, $NAME!"

if ! grep -q "Bash" <<< "$NAME"; then
  echo "The name does not include 'Bash'" >&2
fi

cat <<EOF
This script demonstrates:
 - positional parameters (
 - quotes around values
 - stderr output
EOF
