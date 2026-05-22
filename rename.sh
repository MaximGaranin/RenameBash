#!/bin/bash

NEW_NAME="piska"

TARGET_DIR="${1:-.}"
DRY_RUN=false
[[ "$*" == *"--dry-run"* ]] && DRY_RUN=true

counter=1

while IFS= read -r -d '' entry; do
    dir=$(dirname "$entry")
    ext=""

    if [[ -f "$entry" ]]; then
        base=$(basename "$entry")
        ext="${base##*.}"
        [[ "$base" == "$ext" ]] && ext=""
        [[ -n "$ext" ]] && ext=".$ext"
    fi

    new_path="$dir/${NEW_NAME}${ext}"
    if [[ -e "$new_path" && "$entry" != "$new_path" ]]; then
        new_path="$dir/${NEW_NAME}_${counter}${ext}"
        ((counter++))
    fi

    if [[ "$entry" != "$new_path" ]]; then
        if $DRY_RUN; then
            echo "[dry-run] $(basename "$entry")  →  $(basename "$new_path")"
        else
            mv -- "$entry" "$new_path"
            echo "Переименовано: $entry  →  $new_path"
        fi
    fi
done < <(find "$TARGET_DIR" -mindepth 1 -depth -print0)
