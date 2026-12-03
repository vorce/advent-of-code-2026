import day3
import file_streams/file_stream
import gleam/int
import gleam/io
import gleam/set
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

// forest map... beep boop

pub fn part1_parse_map_test() {
  let map = "#...#\n.....\n.....\n.....\n#...#"
  assert day3.parse_map(map)
    == day3.Map(
      width: 5,
      tree_coords: set.from_list([#(0, 0), #(4, 0), #(0, 4), #(4, 4)]),
    )
}

pub fn part1_generate_possible_squares_test() {
  let map =
    day3.Map(
      width: 5,
      tree_coords: set.from_list([#(0, 0), #(4, 0), #(0, 4), #(4, 4)]),
    )
  let candidates = day3.generate_possible_squares(#(0, 0), map, set.new())
  assert candidates
    == set.from_list([
      day3.Square(#(0, 0), #(1, 0), #(0, 1), #(1, 1), 1),
      day3.Square(#(0, 0), #(2, 0), #(0, 2), #(2, 2), 2),
      day3.Square(#(0, 0), #(3, 0), #(0, 3), #(3, 3), 3),
      day3.Square(#(0, 0), #(4, 0), #(0, 4), #(4, 4), 4),
      //   day3.Square(#(0, 1), #(1, 1), #(0, 2), #(1, 2), 1),
    //   day3.Square(#(0, 1), #(2, 1), #(0, 3), #(2, 3), 2),
    //   day3.Square(#(0, 1), #(3, 1), #(0, 4), #(3, 4), 3),
    //   day3.Square(#(0, 2), #(1, 2), #(0, 3), #(1, 3), 1),
    //   day3.Square(#(0, 2), #(2, 2), #(0, 4), #(2, 4), 2),
    //   day3.Square(#(0, 3), #(1, 3), #(0, 4), #(1, 4), 1),
    //   day3.Square(#(1, 3), #(2, 3), #(1, 4), #(2, 4), 1),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(1, 2), #(2, 2), #(1, 3), #(2, 3), 1),
    //   day3.Square(#(1, 2), #(3, 2), #(1, 4), #(3, 4), 2),
    //   day3.Square(#(1, 3), #(2, 3), #(1, 4), #(2, 4), 1),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(2, 2), #(3, 2), #(2, 3), #(3, 3), 1),
    //   day3.Square(#(2, 2), #(4, 2), #(2, 4), #(4, 4), 2),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(1, 1), #(2, 1), #(1, 2), #(2, 2), 1),
    //   day3.Square(#(1, 1), #(3, 1), #(1, 3), #(3, 3), 2),
    //   day3.Square(#(1, 1), #(4, 1), #(1, 4), #(4, 4), 3),
    //   day3.Square(#(1, 2), #(2, 2), #(1, 3), #(2, 3), 1),
    //   day3.Square(#(1, 2), #(3, 2), #(1, 4), #(3, 4), 2),
    //   day3.Square(#(1, 3), #(2, 3), #(1, 4), #(2, 4), 1),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(2, 2), #(3, 2), #(2, 3), #(3, 3), 1),
    //   day3.Square(#(2, 2), #(4, 2), #(2, 4), #(4, 4), 2),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(2, 1), #(3, 1), #(2, 2), #(3, 2), 1),
    //   day3.Square(#(2, 1), #(4, 1), #(2, 3), #(4, 3), 2),
    //   day3.Square(#(2, 2), #(3, 2), #(2, 3), #(3, 3), 1),
    //   day3.Square(#(2, 2), #(4, 2), #(2, 4), #(4, 4), 2),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 1), #(4, 1), #(3, 2), #(4, 2), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(1, 0), #(2, 0), #(1, 1), #(2, 1), 1),
    //   day3.Square(#(1, 0), #(3, 0), #(1, 2), #(3, 2), 2),
    //   day3.Square(#(1, 0), #(4, 0), #(1, 3), #(4, 3), 3),
    //   day3.Square(#(1, 1), #(2, 1), #(1, 2), #(2, 2), 1),
    //   day3.Square(#(1, 1), #(3, 1), #(1, 3), #(3, 3), 2),
    //   day3.Square(#(1, 1), #(4, 1), #(1, 4), #(4, 4), 3),
    //   day3.Square(#(1, 2), #(2, 2), #(1, 3), #(2, 3), 1),
    //   day3.Square(#(1, 2), #(3, 2), #(1, 4), #(3, 4), 2),
    //   day3.Square(#(1, 3), #(2, 3), #(1, 4), #(2, 4), 1),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(2, 2), #(3, 2), #(2, 3), #(3, 3), 1),
    //   day3.Square(#(2, 2), #(4, 2), #(2, 4), #(4, 4), 2),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(2, 1), #(3, 1), #(2, 2), #(3, 2), 1),
    //   day3.Square(#(2, 1), #(4, 1), #(2, 3), #(4, 3), 2),
    //   day3.Square(#(2, 2), #(3, 2), #(2, 3), #(3, 3), 1),
    //   day3.Square(#(2, 2), #(4, 2), #(2, 4), #(4, 4), 2),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 1), #(4, 1), #(3, 2), #(4, 2), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(2, 0), #(3, 0), #(2, 1), #(3, 1), 1),
    //   day3.Square(#(2, 0), #(4, 0), #(2, 2), #(4, 2), 2),
    //   day3.Square(#(2, 1), #(3, 1), #(2, 2), #(3, 2), 1),
    //   day3.Square(#(2, 1), #(4, 1), #(2, 3), #(4, 3), 2),
    //   day3.Square(#(2, 2), #(3, 2), #(2, 3), #(3, 3), 1),
    //   day3.Square(#(2, 2), #(4, 2), #(2, 4), #(4, 4), 2),
    //   day3.Square(#(2, 3), #(3, 3), #(2, 4), #(3, 4), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 1), #(4, 1), #(3, 2), #(4, 2), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    //   day3.Square(#(3, 0), #(4, 0), #(3, 1), #(4, 1), 1),
    //   day3.Square(#(3, 1), #(4, 1), #(3, 2), #(4, 2), 1),
    //   day3.Square(#(3, 2), #(4, 2), #(3, 3), #(4, 3), 1),
    //   day3.Square(#(3, 3), #(4, 3), #(3, 4), #(4, 4), 1),
    ])
}

pub fn part1_example1_test() {
  // A robot with program roygbv would travel a total distance of 11
  let map =
    day3.Map(
      width: 5,
      tree_coords: set.from_list([#(0, 0), #(4, 0), #(0, 4), #(4, 4)]),
    )
  assert day3.count_squares(map) == 1
}

pub fn part1_example2_test() {
  let map = "#.###\n.##.#\n##.##\n.#.#.\n.##.#"
  assert map
    |> day3.parse_map()
    |> day3.count_squares()
    == 1
}

pub fn part1_example3_test() {
  let map = "#.#.#\n.....\n#.#.#\n.....\n#.#.#"
  assert map
    |> day3.parse_map()
    |> day3.count_squares()
    == 5
}

pub fn part1_example4_test() {
  let map = "#####\n#####\n#####\n#####\n#####"
  assert map
    |> day3.parse_map()
    |> day3.count_squares()
    == 30
}

pub fn part1_test() {
  let assert Ok(map_stream) = file_stream.open_read("input/day3.txt")

  let parsed_map =
    day3.parse_stream(map_stream, 1, day3.Map(tree_coords: set.new(), width: 0))
  let square_count = day3.count_squares(parsed_map)

  io.println("day 3, part 1: " <> int.to_string(square_count))
  assert square_count == 355
}

pub fn part2_rotated_version_test() {
  let map = "#...#\n.....\n.....\n.....\n#...#"
  let parsed_map = day3.parse_map(map)
  let rotated_version = day3.rotate_map(parsed_map, 45)
  assert rotated_version.tree_coords == set.new()
}
