class_name BSPRoom

var x: int
var y: int
var w: int
var h: int
var isValid : bool = false

func setup(_x: int, _y: int, _w: int, _h: int) -> BSPRoom:
	x = _x
	y = _y
	w = _w
	h = _h
	isValid = true
	return self

func valid():
	return isValid

func center() -> Vector2i:
	return Vector2i(
		x + w / 2,
		y + h / 2
	)
