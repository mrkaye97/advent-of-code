import gleam/int
import gleam/list
import gleam/string
import simplifile

pub fn read(year: Int, day: Int) -> String {
  let path =
    "../data/"
    <> int.to_string(year)
    <> "/"
    <> string.pad_start(int.to_string(day), to: 2, with: "0")
    <> ".txt"

  let assert Ok(contents) = simplifile.read(path)
  contents
}

pub fn read_lines(year: Int, day: Int) -> List(String) {
  read(year, day)
  |> string.split("\n")
  |> list.filter(fn(line) { line != "" })
}
