#!/usr/bin/env bash
# Author: Maulik Meeth | Roll number: add your roll number before submission
set -euo pipefail

name="Maulik Meeth"
roll_number="[add roll number]"
date="$(date '+%Y-%m-%d')"

printf '%s\n' '========================================'
printf 'System Information Report | %s | Roll: %s | Date: %s\n' "$name" "$roll_number" "$date"
printf '%s\n' '========================================'
if command -v lscpu >/dev/null 2>&1; then
  lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); model=$2} /^CPU\(s\)/ {gsub(/^[ \t]+/, "", $2); cores=$2} END {printf "CPU model: %s\nLogical CPUs: %s\n", model, cores}'
else
  printf '%s\n' 'CPU details: lscpu unavailable'
fi
if command -v free >/dev/null 2>&1; then
  free -h | awk '/^Mem:/ {printf "Memory total: %s\nMemory used: %s\n", $2, $3}'
else
  printf '%s\n' 'Memory details: free unavailable'
fi
printf '\n%s\n' 'Top 3 processes by CPU:'
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
printf '\n%s\n' 'Report generated successfully.'
