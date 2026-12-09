#! /usr/bin/env bash

day="$1";

if [[ -z $day ]]; then
  echo "usage: ./get_input.sh <day>"
  exit 1
fi

curl \
  -b "session=$(cat .session)" \
  "https://adventofcode.com/2026/day/$day/input" \
  --output "inputs/day$day.txt"
