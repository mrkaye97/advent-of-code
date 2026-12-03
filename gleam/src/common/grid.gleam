import gleam/dict.{type Dict}
import gleam/list

pub type Point {
  Point(x: Int, y: Int)
}

pub fn new(rows: List(List(a))) -> Dict(Point, a) {
  rows
  |> list.reverse
  |> list.index_fold(dict.new(), fn(grid, row, y) {
    list.index_fold(row, grid, fn(grid, cell, x) {
      dict.insert(grid, Point(x, y), cell)
    })
  })
}
