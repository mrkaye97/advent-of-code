import common/input
import common/output
import gleam/int
import gleam/list
import gleam/result
import gleam/string

type Waypoint {
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
}

fn str_to_waypoint(waypoint: String) -> Waypoint {
  case waypoint {
    "r" -> Red
    "o" -> Orange
    "y" -> Yellow
    "g" -> Green
    "b" -> Blue
    "v" -> Violet
    _ -> panic as "not valid"
  }
}

fn value(color: Waypoint) -> Int {
  case color {
    Red -> 1
    Orange -> 2
    Yellow -> 3
    Green -> 4
    Blue -> 5
    Violet -> 6
  }
}

fn distance(in: Waypoint, out: Waypoint) -> Int {
  case in == out {
    True -> 6
    False ->
      int.modulo(value(out) - value(in), by: 6)
      |> result.unwrap(0)
  }
}

fn parse_input(lines: List(String)) -> List(Waypoint) {
  lines
  |> list.first()
  |> result.unwrap("")
  |> string.to_graphemes()
  |> list.map(str_to_waypoint)
}

fn rotated_value(color: Waypoint) -> Int {
  { value(color) + 4 } % 6 + 1
}

fn solve(input: List(Waypoint)) -> Int {
  let #(_, distance) =
    input
    |> list.fold(#(Red, 0), fn(acc, next_pos) {
      let #(curr_pos, val) = acc

      #(next_pos, val + distance(curr_pos, next_pos))
    })

  distance
}

fn part_1(input: List(Waypoint)) -> Int {
  solve(input)
}

fn part_2(input: List(Waypoint)) -> Int {
  input
  |> list.sort(fn(a, b) { int.compare(rotated_value(b), rotated_value(a)) })
  |> solve()
}

pub fn main() {
  let data = input.read_lines(2026, 2) |> parse_input

  output.run_solution(1, part_1, data)
  output.run_solution(2, part_2, data)
}
