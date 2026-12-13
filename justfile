@day1 test="":
  ./days/day1.py {{test}}

@day2 test="":
  gcc days/day2.c -o ./day2 -fsanitize=address -Wall -O2
  ./day2 {{test}}
  rm day2

@day3 test="":
  julia -t 16 days/day3.jl {{test}}

@fmt:
  black -q days/*.py
  xcrun clang-format -i days/*.c
  julia -e 'using JuliaFormatter; format("days")'
