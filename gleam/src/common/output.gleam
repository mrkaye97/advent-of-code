import gleam/float
import gleam/int
import gleam/io

@external(erlang, "timer", "tc")
fn timer_tc_microseconds(function: fn() -> a) -> #(Int, a)

pub fn run_solution(part: Int, solve: fn(input) -> Int, data: input) -> Nil {
  let part_label = case part {
    1 -> "Part I"
    _ -> "Part II"
  }
  let #(runtime_us, result) = timer_tc_microseconds(fn() { solve(data) })
  let runtime_ms = int.to_float(runtime_us) /. 1000.0

  io.println(
    part_label
    <> ": "
    <> int.to_string(result)
    <> " Execution time: "
    <> float.to_string(runtime_ms)
    <> "ms",
  )
}
