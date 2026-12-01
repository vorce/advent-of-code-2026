import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/string
import simplifile

pub fn order_by_reverse_frequency(a: #(Int, Int), b: #(Int, Int)) {
  case a, b {
    #(_a_id, a_count), #(_b_id, b_count) if a_count > b_count -> order.Lt
    #(_a_id, a_count), #(_b_id, b_count) if a_count < b_count -> order.Gt
    _, _ -> order.Eq
  }
}

pub fn order_by_frequency(a: #(Int, Int), b: #(Int, Int)) {
  case a, b {
    #(_a_id, a_count), #(_b_id, b_count) if a_count < b_count -> order.Lt
    #(_a_id, a_count), #(_b_id, b_count) if a_count > b_count -> order.Gt
    _, _ -> order.Eq
  }
}

pub fn most_common_ids(
  ids: List(Int),
  sort_fn: fn(#(Int, Int), #(Int, Int)) -> order.Order,
) {
  ids
  |> count_occurrence(dict.new())
  |> dict.to_list()
  |> list.sort(sort_fn)
}

fn increment_count(maybe_val: option.Option(Int)) {
  case maybe_val {
    option.Some(count) -> count + 1
    option.None -> 1
  }
}

fn count_occurrence(ids: List(Int), counts: dict.Dict(Int, Int)) {
  case ids {
    [id, ..rest] ->
      count_occurrence(rest, dict.upsert(counts, id, increment_count))
    _ -> counts
  }
}

pub fn id_frequency_product(id_with_frequencies: List(#(Int, Int))) {
  list.fold(id_with_frequencies, 1, fn(acc, elem) {
    case elem {
      #(id, _count) -> acc * id
    }
  })
}

pub fn file_to_list(path: String) {
  case simplifile.read(path) {
    Ok(content) ->
      content
      |> string.split(on: "\n")
      |> list.map(fn(elem) {
        case int.parse(elem) {
          Ok(nr) -> nr
          Error(_) -> panic as "Unable to parse file"
        }
      })
    Error(_err) -> panic as "Unable to read file"
  }
}
