extends RigidBody3D


@export var Cam: Camera3D
@export var Gap: CSGBox3D

var direction

func _input(input: InputEvent) -> void:
	if input.is_action_pressed("click"):
		linear_velocity = direction * 100

func _ready() -> void:
	continuous_cd = true

func _physics_process(delta: float) -> void:
	Cam.position = position + Vector3(0, 15, 0)
	
	var mouse_position = get_viewport().get_mouse_position()
	var ray_origin = Cam.project_ray_origin(mouse_position)
	var ray_direction = Cam.project_ray_normal(mouse_position)
	
	var ray_point = Plane(Vector3.UP, 0.0).intersects_ray(ray_origin, ray_direction)
		
	if ray_point:
		direction = position.direction_to(ray_point)
		Gap.look_at(Vector3(direction.x, Gap.position.y, direction.z) * 1000)
		#Gap.rotation += Vector3(0,0,0.1)
	
	
