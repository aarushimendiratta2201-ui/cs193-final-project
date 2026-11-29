#!/usr/bin/env bash

set -e

TARGET_FILE="README.md"

# Ensure target file exists before doing anything
if [ ! -f "$TARGET_FILE" ]; then
    echo "Warning: $TARGET_FILE not found. Creating a new one."
    echo "# CS 193 Final Project" > "$TARGET_FILE"
fi

# Check the last line of the file. Alternating between adding and removing a blank line
# creates a valid Git contribution every day without letting the file grow on and on.
LAST_LINE=$(tail -n 1 "$TARGET_FILE")

if [ -z "$LAST_LINE" ]; then
    # Using a temp file here instead of 'sed -i' so it can work on multiple kinds of operating systems
    sed '$d' "$TARGET_FILE" > "${TARGET_FILE}.tmp" && mv "${TARGET_FILE}.tmp" "$TARGET_FILE"
    echo "Removed blank line from $TARGET_FILE."
else
    echo "" >> "$TARGET_FILE"
    echo "Addedtrailing blank line to $TARGET_FILE."
fi
