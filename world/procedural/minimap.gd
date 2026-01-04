extends Control

var world_width := 100
var world_height := 100
var tiles: MapTiles
var cell_width := 2
var cell_height := 2

@export var player : Node3D

func _ready():
	tiles = MapGen.generate_tiles_bsp(world_width, world_height, 4)
	
	queue_redraw() # 🔴 THIS IS IMPORTANT

var last_px := -1
var last_py := -1
const TILE_SIZE := 10.0

func _process(_delta):
	var px := int(floor((player.global_position.x + TILE_SIZE / 2) / TILE_SIZE))
	var py := int(floor((player.global_position.z + TILE_SIZE / 2) / TILE_SIZE))

	if px != last_px or py != last_py:
		last_px = px
		last_py = py
		queue_redraw()

func _draw():
	if !tiles: return
	for y in range(tiles.h):
		for x in range(tiles.w):
			var color = _pixel_get_color(x, y)
			if color != Color.WHITE:
				_place_pixel(x, y, color)

func _pixel_get_color(x:int, y:int) -> Color:
	if x == last_px and y == last_py:
		return Color(0.9, 0.3, 0.3)
	
	match tiles.tile_get(x,y):
		MapTiles.FLOOR: return Color(0.8, 0.8, 0.8) # light gray
		MapTiles.WALL: return Color(0.15, 0.15, 0.15) # dark
	return Color.WHITE

func _place_pixel(x:int, y:int, color:Color):
	draw_rect(Rect2(
		Vector2(x * cell_width, y * cell_height),
		Vector2(cell_width, cell_height)
	), color)
