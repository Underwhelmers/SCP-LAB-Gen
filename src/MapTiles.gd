class_name MapTiles
const EMPTY := 2
const FLOOR := 1
const WALL := 0

var w: int
var h: int
var tiles : Array

func _init(_w: int, _h: int):
	w = _w
	h = _h
	tiles = []
	for y in range(w):
		var row := []
		for x in range(h):
			row.append(EMPTY)
		tiles.append(row)

func tile_set(x:int, y:int, val):
	tiles[y][x] = val

func tile_is(x:int, y:int, val) -> bool:
	if y >= tiles.size() or y < 0: return EMPTY
	if x >= tiles[y].size() or x < 0: return EMPTY
	return tiles[y][x] == val

func tile_get(x:int, y:int):
	return tiles[y][x]
