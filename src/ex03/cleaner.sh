#!/bin/bash

INPUT_FILE=../ex02/hh_sorted.csv
OUTPUT_FILE="hh_positions.csv"

head -n 1 "$INPUT_FILE" > "$OUTPUT_FILE"
tail -n +2 "$INPUT_FILE" | while IFS= read -r line; do
    name=$(echo "$line" | cut -d',' -f3 | tr -d '"')
    # Определяем позиции
    positions=""
    # Проверяем каждую позицию и добавляем через /
    if [[ "$name" =~ [Jj]unior ]]; then
        positions="Junior"
    fi
    if [[ "$name" =~ [Mm]iddle ]]; then
        if [ -n "$positions" ]; then
            positions="${positions}/Middle"
        else
            positions="Middle"
        fi
    fi
    if [[ "$name" =~ [Ss]enior ]]; then
        if [ -n "$positions" ]; then
            positions="${positions}/Senior"
        else
            positions="Senior"
        fi
    fi
    # Если позиции не найдены
    if [ -z "$positions" ]; then
        positions="-"
    fi
    # Заменяем название на найденные позиции
    new_line=$(echo "$line" | sed "s/^\([^,]*,[^,]*,\)\"[^\"]*\"\(.*\)/\1\"$positions\"\2/")
    echo "$new_line" >> "$OUTPUT_FILE"
done