import day2
import gleam/int
import gleam/io
import gleam/list
import gleeunit
import simplifile

pub fn main() -> Nil {
  gleeunit.main()
}

// The waypoints appear in a repeating pattern of six colors: red (r), orange (o), yellow (y), green (g), blue (b), and violet (v).
// The robot starts at a red waypoint. So, the first few waypoints look like this:
// roygbvroygbvroygbvroygbv

pub fn part1_example1_test() {
  // A robot with program roygbv would travel a total distance of 11
  let program = "roygbv"
  let distance = day2.eval(program)
  assert distance == 11
}

pub fn part1_example2_test() {
  // A robot with program vbgyor would travel a total distance of 30.
  let program = "vbgyor"
  let distance = day2.eval(program)
  assert distance == 30
}

pub fn part1_example3_test() {
  // A robot with program vvvvvv would travel a total distance of 35.
  let program = "vvvvvv"
  let distance = day2.eval(program)
  assert distance == 35
}

pub fn part1_test() {
  let program = case simplifile.read("input/day2.txt") {
    Ok(content) -> content
    Error(_err) -> panic as "Unable to read day2 file"
  }

  let distance = day2.eval(program)
  io.println("day 2, part 1: " <> int.to_string(distance))
  assert distance == 3585
}

pub fn part2_example1_test() {
  // The program vrvbvg could be rearranged into rvvvbg, a total distance of 33.
  let program = "vrvbvg"
  assert day2.optimize_distance(program) == "rvvvbg"
  assert day2.eval("rvvvbg") == 33
}

pub fn part2_example2_test() {
  // The program groovyyoyo could be rearranged for a total distance of 55
  let dist =
    "groovyyoyo"
    |> day2.optimize_distance()
    |> day2.eval()

  assert dist == 55
}

pub fn part2_example3_test() {
  // The program roygbvroygbvroygbv could be rearranged for a total distance of 103.
  let dist =
    "roygbvroygbvroygbv"
    |> day2.optimize_distance()
    |> day2.eval()

  assert dist == 103
}

pub fn part2_test() {
  let program = case simplifile.read("input/day2.txt") {
    Ok(content) -> content
    Error(_err) -> panic as "Unable to read day2 file"
  }

  let distance =
    program
    |> day2.optimize_distance()
    |> day2.eval()

  io.println("day 2, part 2: " <> int.to_string(distance))
  assert distance == 5977
}
