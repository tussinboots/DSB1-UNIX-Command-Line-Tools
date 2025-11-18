#!/bin/bash

# Simple one-liner - take header from first file, append all others without headers
head -1 $(ls 20*.csv | head -1) > combined.csv && tail -n +2 -q 20*.csv >> combined.csv