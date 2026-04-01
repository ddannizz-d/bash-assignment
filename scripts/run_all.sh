#!/bin/bash
set -euo pipefail

LOG_FILE="logs/app.log"
mkdir -p logs

log() {
    echo "$(date) - $1" >> "$LOG_FILE"
}

run_all() {
    ./scripts/system_check.sh
    ./scripts/backup.sh .
    log "Ran all tasks"
}

system_check() {
    ./scripts/system_check.sh
    log "System check executed"
}

backup() {
    read -p "Enter directory to backup: " dir
    ./scripts/backup.sh "$dir"
    log "Backup executed for $dir"
}

while true; do
    echo "1. Run all"
    echo "2. System check"
    echo "3. Backup"
    echo "4. Exit"

    read -p "Choose an option: " choice

    case $choice in
        1) run_all ;;
        2) system_check ;;
        3) backup ;;
        4) echo "Exiting..."; exit 0 ;;
        *) echo "Invalid option" ;;
    esac
done
