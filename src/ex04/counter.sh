#!/bin/bash
INPUT_FILE=../ex03/hh_positions.csv
OUTPUT_FILE="hh_uniq_positions.csv"

echo "name", "count" > "$OUTPUT_FILE"
 
for position in "Junior" "Middle" "Senior"; do
    count=$(grep -c "\"$position\"" $INPUT_FILE)
    echo "\"$position\",$count" >> $OUTPUT_FILE
done

(head -n 1 $OUTPUT_FILE; tail -n +2 $OUTPUT_FILE | sort -t',' -k2 -nr) > tmp && mv tmp $OUTPUT_FILE

