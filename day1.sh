#!/bin/bash

# Day 1: Shell basics
# Learn how to write and run a simple Bash script.

set -e

echo "Day 1: Hello, DevOps!"

echo "Current directory: $(pwd)"

echo "Listing files in the current folder:"
for entry in *; do
  echo " - $entry"
done

# Show a simple environment variable
MY_NAME="Swapnil_lab"
echo "Welcome, $MY_NAME"
