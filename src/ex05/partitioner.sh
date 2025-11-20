#!/bin/bash

INPUT_FILE=../ex03/hh_positions.csv

HEADER=$(head -1 "$INPUT_FILE")

tail -n +2 "$INPUT_FILE" | while IFS= read -r line; do
    date=$(echo "$line" | cut -d, -f2 | cut -d'T' -f1 | tr -d '"')
    OUTPUT_FILE="${date}.csv"
    
    if [ ! -f "$OUTPUT_FILE" ]; then
        echo "$HEADER" > "$OUTPUT_FILE"
    fi
    
    # добавтиь 
    echo "$line" >> "$OUTPUT_FILE"
done