import day1
import gleam/int
import gleam/io
import gleam/list
import gleeunit

pub fn main() -> Nil {
  gleeunit.main()
}

// six more types of things
// All of the crates, tanks, boxes, and bins are labeled with the ID number of the type of thing they contain
// the Elves have even found a list of each container's ID number (your puzzle input) for you to reference.
// nobody remembers what each ID actually means
// ...
// identify the three most common IDs in the list. For example:
// [57,57,55,57,76,78,57,45,43,78,43,76,43,78,57,45,57,76,43,43,76]
// In this list, the three most common IDs are 76, 57, and 43. Surely, these are the IDs for the gizmos, contraptions, and apparatuses! (Multiplying these IDs together gives 186276.)
// Analyze your list of IDs. What do you get if you multiply together the three IDs which appear most often?

pub fn part1_example_test() {
  let ids = [
    57,
    57,
    55,
    57,
    76,
    78,
    57,
    45,
    43,
    78,
    43,
    76,
    43,
    78,
    57,
    45,
    57,
    76,
    43,
    43,
    76,
  ]

  let top_3_ids =
    ids
    |> day1.most_common_ids(day1.order_by_reverse_frequency)
    |> list.take(3)

  assert top_3_ids == [#(57, 6), #(43, 5), #(76, 4)]
  let product = day1.id_frequency_product(top_3_ids)
  assert product == 186_276
}

// gleeunit test functions end in `_test`
pub fn part1_test() {
  let result =
    "input/day1.txt"
    |> day1.file_to_list()
    |> day1.most_common_ids(day1.order_by_reverse_frequency)
    |> list.take(3)
    |> day1.id_frequency_product()

  io.println("day 1, part 1: " <> int.to_string(result))

  assert result == 50_516_100
}

pub fn part2_example_test() {
  let ids = [
    57,
    57,
    55,
    57,
    76,
    78,
    57,
    45,
    43,
    78,
    43,
    76,
    43,
    78,
    57,
    45,
    57,
    76,
    43,
    43,
    76,
  ]

  let bottom_3_ids =
    ids
    |> day1.most_common_ids(day1.order_by_frequency)
    |> list.take(3)

  assert bottom_3_ids == [#(55, 1), #(45, 2), #(78, 3)]
  let product = day1.id_frequency_product(bottom_3_ids)
  assert product == 193_050
}

pub fn part2_test() {
  let result =
    "input/day1.txt"
    |> day1.file_to_list()
    |> day1.most_common_ids(day1.order_by_frequency)
    |> list.take(3)
    |> day1.id_frequency_product()

  io.println("day 1, part 2: " <> int.to_string(result))
  assert result == 65_444_400
}
