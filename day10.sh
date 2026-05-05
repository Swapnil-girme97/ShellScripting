#!/bin/bash

# Day 10: Production-Ready Shell Script
# Add logging, debug support, and strict mode.

set -euo pipefail

SCRIPT_NAME=$(basename "$0")
LOG_FILE="./day10.log"
DBG=false

while [ "$#" -gt 0 ]; do
  case "$1" in
    --debug)
      DBG=true
      shift
      ;;
    --log)
      LOG_FILE="$2"
      shift 2
      ;;
    *)
      echo "Usage: $SCRIPT_NAME [--debug] [--log <path>]"
      exit 1
      ;;
  esac
done

log() {
  local msg="$1"
  echo "$msg"
  echo "$(date '+%Y-%m-%d %H:%M:%S') - $msg" >> "$LOG_FILE"
}

if [ "$DBG" = true ]; then
  set -x
fi

log "Starting production-ready script"

if [ ! -d "./backup" ]; then
  log "Creating backup directory"
  mkdir -p "./backup"
fi

log "Listing current folder contents"
ls -1

log "Done"
