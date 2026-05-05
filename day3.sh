#!/bin/bash

# Day 3: Conditionals and Tests
# Practice if/else, file checks, string comparisons, and numbers.

set -e

TARGET="/tmp"

if [ -d "$TARGET" ]; then
  echo "Directory exists: $TARGET"
else
  echo "Directory missing: $TARGET"
fi

VALUE=42
if [ "$VALUE" -gt 10 ]; then
  echo "Value ($VALUE) is greater than 10"
else
  echo "Value ($VALUE) is not greater than 10"
fi

INPUT="devops"
if [ "$INPUT" = "devops" ]; then
  echo "String matches 'devops'"
fi

FILE_PATH="./day3.sh"
if [ -f "$FILE_PATH" ]; then
  echo "$FILE_PATH exists"
else
  echo "$FILE_PATH does not exist"
fi
