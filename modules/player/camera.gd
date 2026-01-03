extends Camera3D

@export var mouse_sensitivity := 0.002
var pitch := 0.0
var body : CharacterBody3D

func _ready():
	body = get_parent()
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event):
	if not event is InputEventMouseMotion:
		return
	
	body.rotate_y(-event.relative.x * mouse_sensitivity)

	pitch -= event.relative.y * mouse_sensitivity
	pitch = clamp(pitch, deg_to_rad(-89), deg_to_rad(89))
	rotation.x = pitch

func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
