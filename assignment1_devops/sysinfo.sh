#!/bin/bash

OUTPUT_FILE="sysinfo_$(date +%Y-%m-%d).txt"

collect() {
    echo "===== System Info: $(date) ====="
    echo ""
    echo "Hostname:      $(hostname)"
    echo "Date/Time:     $(date)"
    echo "Logged-in user: $(whoami)"
    echo ""
    echo "--- Disk Usage (/) ---"
    df -h /
    echo ""
    echo "--- Memory Usage ---"
    free -h
    echo ""
    echo "--- Top 5 Processes by Memory ---"
    ps aux --sort=-%mem | awk 'NR==1 || NR<=6' | column -t
}

collect
collect > "$OUTPUT_FILE"
echo ""
echo "Output saved to $OUTPUT_FILE"

# Cron: run every hour
# 0 * * * * /path/to/sysinfo.sh
