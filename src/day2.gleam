import gleam/dict
import gleam/int
import gleam/io
import gleam/string

pub fn eval(program: String) {
  let alphabet_distances =
    dict.from_list([
      #("r", 0),
      #("o", 1),
      #("y", 2),
      #("g", 3),
      #("b", 4),
      #("v", 5),
    ])

  do_eval("r", alphabet_distances, string.to_graphemes(program), 0)
}

fn do_eval(current_pos, alphabet_distances, program, total_distance) {
  case program {
    [next, ..rest] -> {
      let distance = distance_between(alphabet_distances, current_pos, next)
      do_eval(next, alphabet_distances, rest, total_distance + distance)
    }
    [] -> total_distance
  }
}

fn distance_between(
  alphabet_distances: dict.Dict(String, Int),
  start: String,
  end: String,
) {
  let start_pos = dict.get(alphabet_distances, start)
  let end_pos = dict.get(alphabet_distances, end)
  let dist = case start_pos, end_pos {
    Ok(s), Ok(e) if s == e -> 6
    Ok(s), Ok(e) if e > s -> e - s
    Ok(s), Ok(e) if s > e -> {
      let dist_to_start = 6 - s
      dist_to_start + e
    }
    _, _ -> panic as "Wrong input"
  }

  //   io.println(
  //     "Distance between "
  //     <> start
  //     <> " and "
  //     <> end
  //     <> " is: "
  //     <> int.to_string(dist),
  //   )
  dist
}
