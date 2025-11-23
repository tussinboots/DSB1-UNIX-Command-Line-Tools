#!/bin/bash

INPUT_FILE=../ex02/hh_sorted.csv
OUTPUT_FILE="hh_positions.csv"

head -n 1 "$INPUT_FILE" > "$OUTPUT_FILE"

tail -n +2 "$INPUT_FILE" | awk -F, -v OFS=',' '
{
    name = $3
    positions = "-"
    if (name ~ /[Jj]unior/) positions = "Junior"
    if (name ~ /[Mm]iddle/) positions = (positions == "-" ? "Middle" : positions "/Middle")
    if (name ~ /[Ss]enior/) positions = (positions == "-" ? "Senior" : positions "/Senior")

    $3 = "\"" positions "\""  
    print
}' >> "$OUTPUT_FILE"