#!/bin/bash

LOG_DIR="logs"
LOG_FILE="$LOG_DIR/file_manager.log"

mkdir -p "$LOG_DIR"

LOG_FILE="../logs/file_manager.log"
ACTION=$1
FILE1=$2
FILE2=$3

log_action() {
    echo "$(date) - $1" >> "$LOG_FILE"
}

case "$ACTION" in
    create)
        if [[ -e "$FILE1" ]]; then
            echo "File already exists!"
            log_action "Create failed: $FILE1 exists"
        else
		
            touch "$FILE1"
            echo "File created: $FILE1"
            log_action "Created file: $FILE1"
        fi
        ;;

    delete)
        if [[ -e "$FILE1" ]]; then
            rm "$FILE1"
            echo "File deleted: $FILE1"
            log_action "Deleted file: $FILE1"
        else
            echo "File not found!"
            log_action "Delete failed: $FILE1 not found"
        fi
        ;;

    list)
        ls -l
        log_action "Listed files"
        ;;

    rename)
        if [[ -e "$FILE1" ]]; then
            mv "$FILE1" "$FILE2"
            echo "Renamed $FILE1 to $FILE2"
            log_action "Renamed $FILE1 to $FILE2"
        else
            echo "File not found!"
            log_action "Rename failed: $FILE1 not found"
        fi
        ;;

    *)
        echo "Usage: $0 {create|delete|list|rename} filename [newname]"
        ;;
esac
