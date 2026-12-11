#!/bin/bash

echo "===== DISK CLEANER ====="

HOME_DIR="$HOME"

echo "Searching for files larger than 100MB..."

files=$(find "$HOME_DIR" -type f -size +100M 2>/dev/null)

if [ -z "$files" ]; then
    echo "No files larger than 100MB found."
    exit 0
fi

echo "===== LARGE FILES FOUND ====="
echo "$files"

echo ""
read -p "Do you want to delete these files? (yes/no): " choice

if [ "$choice" = "yes" ]; then
    while IFS= read -r file
    do
        rm -i -- "$file"
    done <<< "$files"

    echo "Cleanup process completed."
else
    echo "No files were deleted."
fi
