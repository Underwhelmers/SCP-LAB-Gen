extends Node
var cell_width := 10.0
var cell_height := 10.0
var cell_tall := 12.0

var rng : RandomNumberGenerator
var rng_seed : int

func _ready():
	rng_seed = Time.get_ticks_usec()
	reset_rng()

func reset_rng():
	rng = RandomNumberGenerator.new()
	rng.seed = rng_seed

func generate_tiles_bsp(w:int, h:int, depth := 4) -> MapTiles:
	reset_rng()
	
	var root := BSPNode.new(0, 0, w,h)
	root.split(rng, depth);
	root.create_rooms(rng)
	
	var tiles := MapTiles.new(w, h)
	carve_rooms(tiles, root)
	place_walls(tiles)
	
	return tiles

func calc_pos(pos: Array) -> Vector3:
	if pos.size() == 2: return Vector3(pos[0] * cell_width,0,pos[1] * cell_height)
	if pos.size() >= 3: return Vector3(pos[0] * cell_width,pos[2] * cell_tall,pos[1] * cell_height)
	if pos.size() == 1: return Vector3(pos[0] * cell_width,0,0)
	return Vector3()

func calc_pos2(x:int = 0, y:int = 0, z:int = 0) -> Vector3:
	return Vector3(x * cell_width,z * cell_tall,y * cell_height)



func pick_random(arr:Array):
	return arr[rng.randi_range(0,arr.size()-1)]

func carve_rooms(tiles: MapTiles, node: BSPNode):
	if node.room:
		_room_carve(tiles, node.room)

	if node.roomA and node.roomB:
		_carve_corridor(tiles, node.roomA, node.roomB)

	for c in node.children:
		carve_rooms(tiles,c)


func place_walls(tiles: MapTiles):
	for y in range(tiles.h):
		for x in range(tiles.w):
			if !tiles.tile_is(x,y,MapTiles.EMPTY): continue
			if _is_adjacent_to_floor(tiles, x, y):
				tiles.tile_set(x,y,MapTiles.WALL)


func _is_adjacent_to_floor(tiles: MapTiles, x: int, y: int) -> bool:
	const FLOOR = MapTiles.FLOOR
	if tiles.tile_is(x-1,y-1,FLOOR): return true
	if tiles.tile_is(x+1,y+1,FLOOR): return true
	if tiles.tile_is(x+1,y-1,FLOOR): return true
	if tiles.tile_is(x-1,y+1,FLOOR): return true
	
	if tiles.tile_is(x  ,y-1,FLOOR): return true
	if tiles.tile_is(x  ,y+1,FLOOR): return true
	if tiles.tile_is(x-1,y  ,FLOOR): return true
	if tiles.tile_is(x+1,y  ,FLOOR): return true
	
	return false

func _carve_corridor(tiles: MapTiles, room_a: BSPRoom, room_b: BSPRoom):
	var a := room_a.center()
	var b := room_b.center()

	if rng.randf() < 0.5:
		_carve_horizontal(tiles, a.x, b.x, a.y)
		_carve_vertical(tiles, a.y, b.y, b.x)
	else:
		_carve_vertical(tiles, a.y, b.y, a.x)
		_carve_horizontal(tiles, a.x, b.x, b.y)

func _carve_horizontal(tiles: MapTiles, x1: int, x2: int, _y: int):
	for xx in range(min(x1, x2), max(x1, x2) + 1):
		tiles.tile_set(xx,_y,MapTiles.FLOOR)

func _carve_vertical(tiles: MapTiles, y1: int, y2: int, _x: int):
	for yy in range(min(y1, y2), max(y1, y2) + 1):
		tiles.tile_set(_x,yy,MapTiles.FLOOR)

func _room_carve(tiles: MapTiles, rm:BSPRoom):
	for yy in range(rm.y, rm.y + rm.h):
		for xx in range(rm.x, rm.x + rm.w):
			tiles.tile_set(xx,yy, MapTiles.FLOOR)
