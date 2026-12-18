@day1 test="":
  ./days/day1.py {{test}}

@day2 test="":
  gcc days/day2.c -o ./day2 -fsanitize=address -Wall -O2
  ./day2 {{test}}
  rm day2

@day3 test="":
  julia -t 16 days/day3.jl {{test}}

@day4 test="":
  fennel days/day4.fnl {{test}}

@day5 test="":
  ocaml days/day5.ml {{test}}

@day6 test="":
  cd days/day6 && gleam run --no-print-progress -- {{test}}

@fmt:
  black -q days/*.py
  xcrun clang-format -i days/*.c
  julia -e 'using JuliaFormatter; format("days")'
  fnlfmt --fix days/*.fnl
  opam exec --switch=default -- ocamlformat -i --enable-outside-detected-project days/*.ml
  cd days/day6 && gleam format
