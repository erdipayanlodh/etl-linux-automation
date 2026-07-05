#!/bin/bash

LOG_FILE="logs/pipeline.log"

mkdir -p logs

log_message() {
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    echo "$TIMESTAMP INFO $1" | tee -a "$LOG_FILE"
}