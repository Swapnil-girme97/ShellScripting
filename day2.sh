#!/bin/bash

# Day 2: Variables and Quoting
# Learn variable assignment, quoting, and substitution.

set -e

GREETING="Hello"
NAME="Shell Scripting"

echo "$GREETING, $NAME!"

echo 'Single quotes prevent substitution: $GREETING'

echo "Double quotes allow substitution: $GREETING"

COUNT=3
MESSAGE="Repeat this line $COUNT times:"

echo "$MESSAGE"
for i in $(seq 1 $COUNT); do
  echo "  $i) $NAME learning"
done

CURRENT_DATE=$(date '+%Y-%m-%d %H:%M:%S')
echo "Current date/time: $CURRENT_DATE"
