#!/usr/bin/env bash
# Author: Maulik Meeth
set -euo pipefail

if [[ $# -lt 1 ]]; then
  printf 'Usage: ./backup.sh <folder>\n' >&2
  exit 2
fi
source_dir=$1
if [[ ! -d "$source_dir" ]]; then
  printf 'Error: folder does not exist: %s\n' "$source_dir" >&2
  exit 1
fi
backup_dir="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$backup_dir"
timestamp=$(date '+%Y-%m-%d_%H-%M-%S')
archive="$backup_dir/backup_${timestamp}.tar.gz"
if tar -czf "$archive" -C "$(dirname "$source_dir")" "$(basename "$source_dir")"; then
  size=$(du -h "$archive" | awk '{print $1}')
  message="SUCCESS: $archive ($size)"
  printf '%s\n' "$message"
  printf '%s | %s\n' "$(date --iso-8601=seconds)" "$message" >> "$backup_dir/backup.log"
else
  printf 'Error: backup creation failed for %s\n' "$source_dir" >&2
  printf '%s | FAILED: %s\n' "$(date --iso-8601=seconds)" "$source_dir" >> "$backup_dir/backup.log"
  exit 1
fi
