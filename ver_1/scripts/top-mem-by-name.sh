#!/bin/bash

ps -eo comm,%mem --no-headers | \
awk '{a[$1]+=$2} END {
  for(i in a) printf "%-20s %16.2f%%\n", i, a[i]
}' | \
sort -k2 -nr | head -n 10