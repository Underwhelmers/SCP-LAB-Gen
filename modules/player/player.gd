extends CharacterBody3D

@export var speed := 5.0
@export var run_speed := 15.0
@export var jump_velocity := 4.5
@export var fall_speed := 2.0

var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity * delta * fall_speed

	if Input.is_action_just_pressed("move_jump") and is_on_floor():
		velocity.y = jump_velocity * fall_speed

	var input_dir := Vector3.ZERO
	if Input.is_action_pressed("move_forward"):
		input_dir -= transform.basis.z
	if Input.is_action_pressed("move_back"):
		input_dir += transform.basis.z
	if Input.is_action_pressed("move_left"):
		input_dir -= transform.basis.x
	if Input.is_action_pressed("move_right"):
		input_dir += transform.basis.x

	input_dir = input_dir.normalized()
	
	if Input.is_action_pressed("move_run"):
		velocity.x = input_dir.x * run_speed
		velocity.z = input_dir.z * run_speed
	else:
		velocity.x = input_dir.x * speed
		velocity.z = input_dir.z * speed
		

	move_and_slide()
