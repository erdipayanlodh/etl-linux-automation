#!/bin/bash

echo "=================================="
echo " Linux ETL Automation "
echo "=================================="

INPUT_DIR="input"

echo "Checking if input directory exists..."

if [ ! -d "$INPUT_DIR" ]; then
    echo "ERROR: Input directory not found."
    exit 1
fi

echo "Input directory found."

FILE_COUNT=$(find "$INPUT_DIR" -maxdepth 1 -name "*.csv" | wc -l)

if [ "$FILE_COUNT" -eq 0 ]; then
    echo "ERROR: No CSV files found."
    exit 1
fi

echo "Found $FILE_COUNT CSV file(s):"

find "$INPUT_DIR" -maxdepth 1 -name "*.csv"

echo
echo "Validation Successful!"