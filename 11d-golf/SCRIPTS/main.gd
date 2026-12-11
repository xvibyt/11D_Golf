extends Node3D


@export var Worlds: Array[PackedScene]
var current_world

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_load_menu(0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _load_level(level):
	$WorldEnvironment.environment = load("res://ASSETS/def_environment.tres")
	current_world.queue_free()
	#current_world = preload("res://WORLDS/level_1.tscn").instantiate()
	current_world = Worlds[level].instantiate()
	add_child(current_world)
	current_world.LevelFinished.connect(_load_menu)

func _load_menu(finished_level):
	if current_world:
		current_world.queue_free()
	current_world = preload("res://WORLDS/menu.tscn").instantiate()
	add_child(current_world)
	current_world.SelectLevel.connect(_load_level)
