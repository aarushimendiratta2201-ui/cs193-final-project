#!/usr/bin/env bash

# exit immediately if any command fails so GitHub actions catches errors
set -e

TARGET_FILE="README.md"

# Verify the target file exists before appending so the script doesn't crash
if [ ! -f "$TARGET_FILE" ]; then
    echo "Warning: $TARGET_FILE not found. Creating a new one."
    touch "$TARGET_FILE"
fi

# Append a blank line to register a file modification for Git without altering visible text
echo "" >> "$TARGET_FILE"
echo "Successfully updated $TARGET_FILE."
