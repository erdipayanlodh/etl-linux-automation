#!/bin/bash
source scripts/logger.sh

echo "=================================="
echo " Linux ETL Automation "
echo "=================================="

INPUT_DIR="input"

log_message "Checking input directory..."
log_message "Pipeline Started"

if [ ! -d "$INPUT_DIR" ]; then
    echo "ERROR: Input directory not found."
    exit 1
fi

log_message "Input directory found."

FILE_COUNT=$(find "$INPUT_DIR" -maxdepth 1 -name "*.csv" | wc -l)

if [ "$FILE_COUNT" -eq 0 ]; then
    echo "ERROR: No CSV files found."
    exit 1
fi

echo "Found $FILE_COUNT CSV file(s):"

find "$INPUT_DIR" -maxdepth 1 -name "*.csv"

echo
log_message "Validation Successful."
log_message "Pipeline Finished"