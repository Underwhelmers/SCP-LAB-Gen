extends Control

@export var width := 8.0
@export var thickness := 2.0
@export var color := Color.WHITE

func _ready():
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _draw():
	var center = width / 2

	# Horizontal line
	draw_rect(
		Rect2(Vector2(0, center - thickness / 2), Vector2(width, thickness)),
		color
	)

	# Vertical line
	draw_rect(
		Rect2(Vector2(center - thickness / 2, 0), Vector2(thickness, width)),
		color
	)

func _process(_delta):
	queue_redraw()
