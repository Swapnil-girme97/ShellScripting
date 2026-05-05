#!/bin/bash

# Day 4: Loops and Functions
# Learn how to build reusable functions and iterate over values.

set -e

print_header() {
  local title="$1"
  echo
  echo "======================"
  echo "${title}"
  echo "======================"
}

list_files() {
  local path="$1"
  for file in "$path"/*; do
    [ -e "$file" ] || continue
    echo "- $(basename "$file")"
  done
}

print_header "Counting from 1 to 5"
for i in {1..5}; do
  echo "Count: $i"
done

print_header "Listing files in current folder"
list_files "."
