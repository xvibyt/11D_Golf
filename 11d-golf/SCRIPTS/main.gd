extends Node3D


@export var Worlds: Array[PackedScene]
@export var Cam: Camera3D
@export var Ball: RigidBody3D

signal UpdateMenuStats(int)

var current_world

func _ready() -> void:
	_load_menu(0, 0)

func _process(_delta: float) -> void:
	pass

func _load_level(level):
	$WorldEnvironment.environment = load("res://ASSETS/def_environment.tres")
	current_world.queue_free()
	current_world = Worlds[level].instantiate()
	add_child(current_world)
	current_world.LevelFinished.connect(_load_menu)

func _load_menu(finished_level, strokes):
	prints("Finished Level:", finished_level)
	prints("Strokes needed:", strokes)
	if current_world:
		Cam.make_current() # also works without, just in case
		current_world.queue_free()
	current_world = preload("res://WORLDS/menu.tscn").instantiate()
	add_child(current_world)
	current_world.SelectLevel.connect(_load_level)
	if finished_level > 0:
		UpdateMenuStats.emit(finished_level, strokes)
