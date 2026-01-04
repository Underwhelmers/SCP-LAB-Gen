class_name BSPNode

var x: int
var y: int
var w: int
var h: int

const ROOM_SIZE = 8

var children: Array[BSPNode] = []
var room: BSPRoom = null
var roomA: BSPRoom = null
var roomB: BSPRoom = null

func _init(_x: int, _y: int, _w: int, _h: int):
	x = _x
	y = _y
	w = _w
	h = _h

func split(rng: RandomNumberGenerator, depth := 4):
	if w < ROOM_SIZE*2+1 or h < ROOM_SIZE*2+1 or depth < 1:
		return

	var horizontal := rng.randf() < 0.5

	if horizontal:
		@warning_ignore("integer_division")
		var split_y := y + h / 2
		children = [
			BSPNode.new(x, y, w, split_y - y),
			BSPNode.new(x, split_y, w, y + h - split_y)
		]
	else:
		@warning_ignore("integer_division")
		var split_x := x + w / 2
		children = [
			BSPNode.new(x, y, split_x - x, h),
			BSPNode.new(split_x, y, x + w - split_x, h)
		]

	children[0].split(rng, depth - 1)
	children[1].split(rng, depth - 1)


func create_rooms(rng: RandomNumberGenerator):
	if children.size() > 0:
		for c in children:
			c.create_rooms(rng)

		roomA = children[0]._get_room()
		roomB = children[1]._get_room()
		return

	# Leaf
	var rw := ROOM_SIZE + rng.randi_range(0, ROOM_SIZE-1)
	var rh := ROOM_SIZE + rng.randi_range(0, ROOM_SIZE-1)

	var max_x = max(1, w - rw - 2) -1
	var max_y = max(1, h - rh - 2) -1

	room = BSPRoom.new().setup(
		x + 1 + rng.randi_range(0, max_x),
		y + 1 + rng.randi_range(0, max_y),
		rw, rh
	)

func _get_room() -> BSPRoom:
	if room: return room
	if children.is_empty(): return null

	var rooms := []
	for c in children:
		var r := c._get_room()
		if r: rooms.append(r)

	if rooms.is_empty(): return null
	return MapGen.pick_random(rooms)
