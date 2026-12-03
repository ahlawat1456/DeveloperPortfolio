#!/bin/bash
# Author: Nishant Ahlawat (Roll No: <Your Roll Number>)
# Description: Backs up a specified folder to ~/DeveloperPortfolio_Backups/ as a .tar.gz archive.

# Check that an argument is provided
if [ $# -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_FOLDER="${1%/}"

# Check that the provided folder exists
if [ ! -d "$SOURCE_FOLDER" ]; then
    echo "Error: Folder '$SOURCE_FOLDER' does not exist."
    exit 1
fi

# Create backup directory
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Timestamped archive name
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"
ARCHIVE_PATH="${BACKUP_DIR}/${ARCHIVE_NAME}"
LOG_FILE="${BACKUP_DIR}/backup.log"

# Create compressed backup archive
if tar -czf "$ARCHIVE_PATH" -C "$(dirname "$SOURCE_FOLDER")" "$(basename "$SOURCE_FOLDER")"; then
    SIZE=$(du -h "$ARCHIVE_PATH" | awk '{print $1}')
    echo "Backup created successfully!"
    echo "Filename : $ARCHIVE_NAME"
    echo "Location : $ARCHIVE_PATH"
    echo "Size     : $SIZE"
    echo "[$TIMESTAMP] SUCCESS: Created $ARCHIVE_NAME (Size: $SIZE) from $SOURCE_FOLDER" >> "$LOG_FILE"
else
    echo "Error: Backup failed."
    echo "[$TIMESTAMP] FAILED: Could not back up $SOURCE_FOLDER" >> "$LOG_FILE"
    exit 1
fi
