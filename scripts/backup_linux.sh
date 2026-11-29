#!/bin/bash

source_dir="$HOME/assignment/linux"
backup_dir="$HOME/assignment/backups"

if [[ ! -d "$source_dir" ]]; then
    printf 'Error: source directory does not exist: %s\n' "$source_dir" >&2
    exit 1
fi

mkdir -p "$backup_dir" || exit 1
timestamp=$(date +%F-%H%M)
archive="$backup_dir/linux-$timestamp.tar.gz"

if tar -czf "$archive" -C "$HOME/assignment" linux; then
    printf 'Created backup: %s\n' "$archive"
else
    printf 'Error: failed to create backup: %s\n' "$archive" >&2
    exit 1
fi
