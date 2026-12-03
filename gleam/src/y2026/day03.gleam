import common/grid
import common/input
import common/output
import gleam/dict
import gleam/int
import gleam/list
import gleam/result
import gleam/string

fn parse_input(lines: List(String)) -> dict.Dict(grid.Point, Bool) {
  lines
  |> list.map(fn(line) {
    line |> string.to_graphemes() |> list.map(fn(char) { char == "#" })
  })
  |> grid.new()
}

type Direction {
  Northeast
  Northwest
  Southeast
  Southwest
}

type Corner {
  Corner(corner: Direction, point: grid.Point, value: Bool)
}

fn is_valid(corners: List(Corner)) -> Bool {
  corners |> list.all(fn(x) { x.value })
}

fn grid_size(input: dict.Dict(grid.Point, Bool)) -> Int {
  input
  |> dict.to_list()
  |> list.map(fn(p) {
    let #(pt, _) = p

    int.max(pt.x, pt.y)
  })
  |> list.max(int.compare)
  |> result.unwrap(0)
}

fn consider_candidates(
  input: dict.Dict(grid.Point, Bool),
  point: grid.Point,
  size: Int,
) -> Int {
  let max_n = size - int.max(point.x, point.y)
  let nw =
    Corner(
      corner: Northwest,
      point: point,
      value: dict.get(input, point) |> result.unwrap(False),
    )

  int.range(from: 1, to: max_n + 1, with: 0, run: fn(acc, n) {
    let sq = [
      nw,
      Corner(
        corner: Northeast,
        point: grid.Point(point.x + n, y: point.y),
        value: dict.get(input, grid.Point(point.x + n, y: point.y))
          |> result.unwrap(False),
      ),
      Corner(
        corner: Southwest,
        point: grid.Point(point.x, y: point.y + n),
        value: dict.get(input, grid.Point(point.x, y: point.y + n))
          |> result.unwrap(False),
      ),
      Corner(
        corner: Southeast,
        point: grid.Point(point.x + n, y: point.y + n),
        value: dict.get(input, grid.Point(point.x + n, y: point.y + n))
          |> result.unwrap(False),
      ),
    ]

    case is_valid(sq) {
      True -> acc + 1
      False -> acc
    }
  })
}

fn part_1(input: dict.Dict(grid.Point, Bool)) -> Int {
  let grid_size = grid_size(input)

  input
  |> dict.to_list()
  |> list.filter(fn(c) { c.1 })
  |> list.map(fn(c) { consider_candidates(input, c.0, grid_size) })
  |> int.sum()
}

fn part_2(_input: dict.Dict(grid.Point, Bool)) -> Int {
  0
}

pub fn main() {
  let data = input.read_lines(2026, 3) |> parse_input

  output.run_solution(1, part_1, data)
  output.run_solution(2, part_2, data)
}
