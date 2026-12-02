#!/bin/bash

SOURCE_DIR="$HOME/DeveloperPortfolio"
BACKUP_DIR="$HOME/backup"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/DeveloperPortfolio_$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_FILE" \
    --exclude="$SOURCE_DIR/.git" \
    "$SOURCE_DIR"

echo "========================================"
echo "        BACKUP COMPLETED"
echo "========================================"
echo "Source      : $SOURCE_DIR"
echo "Backup      : $BACKUP_FILE"
echo "Backup Size : $(du -h "$BACKUP_FILE" | cut -f1)"
echo "Status      : SUCCESS"
echo "========================================"
