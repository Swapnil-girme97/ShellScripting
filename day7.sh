#!/bin/bash

# Day 7: File Automation and Backup
# Create a simple backup script for a folder.

set -euo pipefail

SOURCE_DIR="."
BACKUP_DIR="./backup"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
ARCHIVE_NAME="backup_$TIMESTAMP.tar.gz"

mkdir -p "$BACKUP_DIR"

echo "Backing up files from $SOURCE_DIR to $BACKUP_DIR/$ARCHIVE_NAME"
tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" -C "$SOURCE_DIR" .

echo "Backup complete"
