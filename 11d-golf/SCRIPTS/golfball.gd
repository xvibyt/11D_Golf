extends RigidBody3D


signal AddStroke

var SoundPlayer := AudioStreamPlayer.new()

@export var MinigameScene: PackedScene

@export var Cam: Camera3D
@export var Gap: CSGBox3D



var Minigame
var direction
var locked_direction
var charged_power
var stroke_in_progress = false

func _input(input: InputEvent) -> void:
	if not stroke_in_progress and input.is_action_pressed("click"):
		stroke_in_progress = true
		locked_direction = direction
		AddStroke.emit()
		Minigame = MinigameScene.instantiate()
		add_child(Minigame)
		Cam.clear_current(false)
		var Cam2D: Camera2D = Minigame.get_node("Camera2D")
		Cam2D.make_current()
		print("PLEASE ONCE")
		Minigame.MinigameFinished.connect(_minigame_finished)

func _minigame_finished(power):
	Cam.make_current()
	Minigame.queue_free()
	prints("Your power:", power)
	charged_power = power
	var audio = load("res://ASSETS/golf_swing.wav")
	SoundPlayer.stream = audio
	SoundPlayer.play()
	linear_velocity = locked_direction * charged_power
	var ball_is_moving = true
	while ball_is_moving:
		if linear_velocity.length() < 0.01:
			stroke_in_progress = false
			ball_is_moving = false
		await get_tree().create_timer(0.01).timeout

func _ready() -> void:
	continuous_cd = true
	add_child(SoundPlayer)
	

func _physics_process(_delta: float) -> void:
	Cam.position = position + Vector3(0, 25, 0)
	if linear_velocity.length() < 0.3:
		linear_velocity = Vector3.ZERO
	
	var mouse_position = get_viewport().get_mouse_position()
	var ray_origin = Cam.project_ray_origin(mouse_position)
	var ray_direction = Cam.project_ray_normal(mouse_position)
	
	var ray_point = Plane(Vector3.UP, 0.0).intersects_ray(ray_origin, ray_direction)
	
	if ray_point: # unnecessary I believe
		direction = position.direction_to(ray_point)
		Gap.look_at(Vector3(direction.x, Gap.position.y, direction.z) * 1000)
	
	
