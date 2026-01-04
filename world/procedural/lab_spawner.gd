extends Node3D

@export var segment_scene: PackedScene
@export var segment_length := 10.0
@export var visible_range := 5
@export var labNode: Node

var spawned_segments := {}  # Dictionary<int, Node3D>

func _process(_delta):
	var current_index := world_to_segment(global_position.z)
	update_segments(current_index)

func world_to_segment(z: float) -> int:
	return int(floor(z / segment_length))

func update_segments(center_index: int):
	var needed := {}

	for i in range(center_index - visible_range, center_index + visible_range + 1):
		needed[i] = true

		if not spawned_segments.has(i):
			spawn_segment(i)

	# Despawn anything not needed
	for i in spawned_segments.keys():
		if not needed.has(i):
			despawn_segment(i)

func spawn_segment(index: int):
	var segment := segment_scene.instantiate()
	labNode.add_child(segment)
	
	var cellx = floor((global_position.x+segment_length/2) / segment_length) * segment_length
	var celly = floor(global_position.y / segment_length) * segment_length
	
	segment.global_position = Vector3(cellx, celly, index * segment_length)

	spawned_segments[index] = segment

func despawn_segment(index: int):
	var segment : Node3D = spawned_segments[index]
	segment.queue_free()
	spawned_segments.erase(index)
