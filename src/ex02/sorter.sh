#!/bin/sh

OUTPUT_FILE="hh_sorted.csv"

head -n 1 ../ex01/hh.csv > "$OUTPUT_FILE"
tail -n +2 ../ex01/hh.csv | sort -t ',' -k2 -k1 >> "$OUTPUT_FILE"


#sort -t ',' -k2 ../ex01/hh.csv > hh_sorted.csv

#sort -t ',' -k1 ../ex01/hh.csv > hh_sorted.csv

#sort -k2 -n ../ex01/hh.csv > hh_sorted.csv 