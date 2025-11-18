

#INPUT_FILE=../ex03/hh_positions.csv

#tail -n +2 "$INPUT_FILE" | cut -d, -f2 | cut -d'T' -f1 | tr -d '"' | sort -u | while read date; do
#    OUTPUT_FILE="${date}.csv"
#    touch "$OUTPUT_FILE"
#done


#!/bin/bash

INPUT_FILE=../ex03/hh_positions.csv

# Read the header first
HEADER=$(head -1 "$INPUT_FILE")

# Process each data line and append to appropriate date file
tail -n +2 "$INPUT_FILE" | while IFS= read -r line; do
    # Extract date from the line (second field)
    date=$(echo "$line" | cut -d, -f2 | cut -d'T' -f1 | tr -d '"')
    OUTPUT_FILE="${date}.csv"
    
    # Write header if file doesn't exist
    if [ ! -f "$OUTPUT_FILE" ]; then
        echo "$HEADER" > "$OUTPUT_FILE"
    fi
    
    # Append the current line
    echo "$line" >> "$OUTPUT_FILE"
done