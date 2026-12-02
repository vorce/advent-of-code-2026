import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/order
import gleam/string

fn alphabet_distances() {
  dict.from_list([
    #("r", 0),
    #("o", 1),
    #("y", 2),
    #("g", 3),
    #("b", 4),
    #("v", 5),
  ])
}

pub fn eval(program: String) {
  do_eval("r", alphabet_distances(), string.to_graphemes(program), 0)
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

pub fn order_by_distance(a: #(String, Int), b: #(String, Int)) {
  case a, b {
    #(_a_id, a_count), #(_b_id, b_count) if a_count > b_count -> order.Lt
    #(_a_id, a_count), #(_b_id, b_count) if a_count < b_count -> order.Gt
    _, _ -> order.Eq
  }
}

pub fn optimize_distance(program: String) {
  let alphabet_distances = alphabet_distances()
  program
  |> string.to_graphemes()
  |> list.sort(fn(a, b) {
    let a_dist = distance_between(alphabet_distances, "r", a)
    let b_dist = distance_between(alphabet_distances, "r", b)
    case a_dist, b_dist {
      a_dist, b_dist if a_dist > b_dist -> order.Lt
      a_dist, b_dist if a_dist < b_dist -> order.Gt
      _, _ -> order.Eq
    }
  })
  |> string.join(with: "")
}
