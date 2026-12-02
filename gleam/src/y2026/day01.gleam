import common/input
import common/output
import gleam/dict
import gleam/int
import gleam/list

type OrderBy {
  Desc
  Asc
}

fn parse_input(lines: List(String)) -> List(#(Int, Int)) {
  lines
  |> list.filter_map(fn(x) { int.parse(x) })
  |> list.group(fn(x) { x })
  |> dict.map_values(fn(_k, g) { list.length(g) })
  |> dict.to_list()
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
}

fn find_product(input: List(#(Int, Int)), order: OrderBy) -> Int {
  case order {
    Desc -> list.reverse(input)
    Asc -> input
  }
  |> list.take(3)
  |> list.fold(1, fn(x, acc) { x * acc.0 })
}

fn part_1(input: List(#(Int, Int))) -> Int {
  find_product(input, Desc)
}

fn part_2(input: List(#(Int, Int))) -> Int {
  find_product(input, Asc)
}

pub fn main() {
  let data =
    input.read_lines(2026, 1)
    |> parse_input

  output.run_solution(1, part_1, data)
  output.run_solution(2, part_2, data)
}
