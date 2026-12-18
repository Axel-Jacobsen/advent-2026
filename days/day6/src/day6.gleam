import argv
import gleam/int
import gleam/io
import gleam/string
import simplifile

const test_input = "paste the example here"

fn part1(lines: List(String)) -> Int {
  let _ = lines
  0
}

fn part2(lines: List(String)) -> Int {
  let _ = lines
  0
}

pub fn main() -> Nil {
  let raw = case argv.load().arguments {
    ["test", ..] -> test_input
    _ -> {
      let assert Ok(contents) = simplifile.read("../../inputs/day6.txt")
      contents
    }
  }
  let lines = raw |> string.trim |> string.split("\n")

  io.println("part 1: " <> int.to_string(part1(lines)))
  io.println("part 2: " <> int.to_string(part2(lines)))
}
