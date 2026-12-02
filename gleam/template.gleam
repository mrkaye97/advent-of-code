import common/input
import common/output

fn parse_input(lines: List(String)) -> List(String) {
  lines
}

fn part_1(_input: List(String)) -> Int {
  0
}

fn part_2(_input: List(String)) -> Int {
  0
}

pub fn main() {
  let data = input.read_lines(__YEAR__, __DAY__) |> parse_input

  echo data

  output.run_solution(1, part_1, data)
  output.run_solution(2, part_2, data)
}
