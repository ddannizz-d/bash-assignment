#!/bin/bash

LOG_FILE="../logs/process_monitor.log"
mkdir -p logs:
services=("nginx" "ssh" "docker")

PROCESS=$1

if [[ -z "$PROCESS" ]]; then
    echo "Usage: $0 <process_name>"
    exit 1
fi

if pgrep "$PROCESS" > /dev/null; then
    echo "$PROCESS is Running"
    echo "$(date) - $PROCESS Running" >> "$LOG_FILE"
else
    echo "$PROCESS is Stopped. Attempting restart..."
    echo "Restarted (simulated)"
    echo "$(date) - $PROCESS Restarted" >> "$LOG_FILE"
fi
