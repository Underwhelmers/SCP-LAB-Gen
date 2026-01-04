extends Node
# class Lab
@export var world_width := 100
@export var world_height := 100

@export var floor_scene : PackedScene
@export var wall_scene : PackedScene

@export var player : Node3D

func _ready():
	var tiles := MapGen.generate_tiles_bsp(world_width, world_height, 4)
	
	spawn_tiles(tiles)

func spawn_tiles(tiles: MapTiles):
	var floors := []
	
	for y in range(tiles.h):
		for x in range(tiles.w):
			_spawn_tile(tiles, floors, x, y)
	
	var spawn = MapGen.pick_random(floors)
	player.global_position = MapGen.calc_pos(spawn)

func _spawn_tile(tiles:MapTiles, floors:Array, x:int, y:int):
	var scene: PackedScene = null

	match tiles.tile_get(x,y):
		MapTiles.FLOOR:
			scene = floor_scene
			floors.append([x,y])
		MapTiles.WALL:
			scene = wall_scene

	if scene == null: return
	var instance := scene.instantiate()
	add_child(instance)

	instance.global_position = MapGen.calc_pos2(x,y)
