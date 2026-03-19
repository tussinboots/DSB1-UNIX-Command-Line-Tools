#!/bin/bash

head -1 $(ls 20*.csv | head -1) > hh_positions.csv && tail -n +2 -q 20*.csv >> hh_positions.csv
