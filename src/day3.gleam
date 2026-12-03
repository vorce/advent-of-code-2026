import file_streams/file_stream
import file_streams/file_stream_error
import gleam/int
import gleam/io
import gleam/list
import gleam/result
import gleam/set
import gleam/string

pub type Map {
  Map(width: Int, tree_coords: set.Set(#(Int, Int)))
}

pub type Square {
  Square(
    top_left: #(Int, Int),
    top_right: #(Int, Int),
    bottom_left: #(Int, Int),
    bottom_right: #(Int, Int),
    size: Int,
  )
}

pub fn coord_to_string(coord: #(Int, Int)) {
  let #(x, y) = coord
  "(x: " <> int.to_string(x) <> ", y: " <> int.to_string(y) <> ")"
}

pub fn square_to_string(square: Square) {
  "{ "
  <> "top_left: "
  <> coord_to_string(square.top_left)
  <> ", top_right: "
  <> coord_to_string(square.top_right)
  <> ", bottom_left: "
  <> coord_to_string(square.bottom_left)
  <> ", bottom_right: "
  <> coord_to_string(square.bottom_right)
  <> ", size: "
  <> int.to_string(square.size)
  <> " }"
}

pub fn parse_stream(stream: file_stream.FileStream, line_nr: Int, acc: Map) {
  case file_stream.read_line(stream) {
    Ok(line) -> {
      let width = case line_nr {
        1 -> string.length(line)
        _ -> acc.width
      }

      let new_tree_coords =
        #(line_nr, line)
        |> parse_line()
        |> set.from_list()

      parse_stream(
        stream,
        line_nr + 1,
        Map(
          width: width,
          tree_coords: set.union(acc.tree_coords, new_tree_coords),
        ),
      )
    }
    Error(file_stream_error.Eof) -> acc
    _ -> acc
  }
}

fn parse_line(indexed_row: #(Int, String)) {
  let #(row_index, row) = indexed_row

  // This is inefficient and convoluted, must be a better way
  row
  |> string.to_graphemes()
  |> list.index_map(fn(char, col_index) { #(#(col_index, row_index), char) })
  |> list.filter(fn(coord_char) {
    let #(_coord, char) = coord_char
    char == "#"
  })
  |> list.map(fn(coord_char) {
    let #(coord, _char) = coord_char
    coord
  })
}

// Create a set of set of coordinate tuples that contains trees ("#")
pub fn parse_map(map: String) {
  let map_rows = string.split(map, on: "\n")
  let map_width =
    map_rows
    |> list.first()
    |> result.unwrap("")
    |> string.length()

  let tree_coords =
    map_rows
    |> list.index_map(fn(row, index) { #(index, row) })
    |> list.flat_map(parse_line)
    |> set.from_list()

  Map(width: map_width, tree_coords: tree_coords)
}

fn generate_sizes(pos: #(Int, Int), map_width: Int) {
  let #(x, y) = pos

  list.repeat(0, times: map_width - x - 1)
  |> list.index_map(fn(_bla, index) { index + 1 })
  |> list.filter(fn(size) { size <= map_width - y - 1 })
}

pub fn generate_possible_squares(
  current_pos: #(Int, Int),
  map: Map,
  acc: set.Set(Square),
) {
  // io.println("Starting square candidate for: " <> coord_to_string(current_pos))
  case current_pos {
    #(x, _y) if x >= map.width -> acc
    #(_x, y) if y >= map.width -> acc
    #(x, y) if x >= map.width - 1 && y >= map.width - 2 -> acc
    #(x, y) -> {
      let new_squares = case set.contains(map.tree_coords, current_pos) {
        True ->
          current_pos
          |> generate_sizes(map.width)
          |> list.map(fn(size) {
            Square(
              top_left: current_pos,
              top_right: #(x + size, y),
              bottom_left: #(x, y + size),
              bottom_right: #(x + size, y + size),
              size: size,
            )
          })
          |> set.from_list()
        False -> set.new()
      }

      let new_coord = case current_pos {
        #(x, _y) if x == map.width - 2 -> #(0, y + 1)
        #(x, y) -> #(x + 1, y)
      }

      set.union(new_squares, generate_possible_squares(new_coord, map, acc))
    }
  }
}

pub fn count_squares(map: Map) {
  let candidates = generate_possible_squares(#(0, 0), map, set.new())

  set.fold(candidates, 0, fn(acc, square) {
    let square_coords = [
      square.top_left,
      square.top_right,
      square.bottom_left,
      square.bottom_right,
    ]
    case
      list.all(square_coords, fn(coord) { set.contains(map.tree_coords, coord) })
    {
      True -> {
        // io.println("Found square: " <> square_to_string(square))
        acc + 1
      }
      False -> acc
    }
  })
}

pub fn rotate_map(map: Map, angle: Int) {
  todo
}
