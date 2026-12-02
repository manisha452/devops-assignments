#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <log-file>"
    exit 1
fi

LOG="$1"

if [ ! -f "$LOG" ]; then
    echo "Error: file '$LOG' not found"
    exit 1
fi

echo "===== Log Report: $LOG ====="
echo ""
echo "Total requests:  $(wc -l < "$LOG")"
echo "404 errors:      $(grep -c ' 404 ' "$LOG")"
echo ""
echo "--- Top 3 IP Addresses ---"
awk '{print $1}' "$LOG" | sort | uniq -c | sort -rn | head -3 | awk '{print $2, "-", $1, "requests"}'
