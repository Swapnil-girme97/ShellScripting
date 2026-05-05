#!/bin/bash

# Day 6: Text Processing with grep, sed, and awk

set -euo pipefail

TEXT="apple banana apple cherry banana"

echo "Original text: $TEXT"

echo
if echo "$TEXT" | grep -q "banana"; then
  echo "Found banana"
fi

echo
# Replace apple with orange using sed
REPLACED=$(echo "$TEXT" | sed 's/apple/orange/g')
echo "After sed replace: $REPLACED"

echo
# Count words using awk
WORD_COUNT=$(echo "$TEXT" | awk '{print NF}')
echo "Word count: $WORD_COUNT"

# Print unique sorted words
echo "$TEXT" | tr ' ' '\n' | sort | uniq -c
