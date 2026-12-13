extends Node3D


var AudioPlayer := AudioStreamPlayer.new()

@export var Worlds: Array[PackedScene]
@export var Cam: Camera3D

signal UpdateMenuStats(int)

var current_world
var all_level_stats: Dictionary

func _ready() -> void:
	add_child(AudioPlayer)
	_load_menu(0, 0) 

func _process(_delta: float) -> void:
	pass

func _load_level(level):
	var introsound = load("res://ASSETS/intro.mp3")
	AudioPlayer.stream = introsound
	AudioPlayer.play()
	$WorldEnvironment.environment = load("res://ASSETS/def_environment.tres")
	current_world.queue_free()
	current_world = Worlds[level].instantiate()
	add_child(current_world)
	current_world.LevelFinished.connect(_load_menu)

func _load_menu(finished_level, strokes):
	var introsound = load("res://ASSETS/intro.mp3")
	AudioPlayer.stream = introsound
	AudioPlayer.play()
	prints("Finished Level:", finished_level)
	prints("Strokes needed:", strokes)
	if current_world:
		Cam.make_current() # also works without, just in case
		current_world.queue_free()
		await get_tree().process_frame
	current_world = preload("res://WORLDS/menu.tscn").instantiate()
	add_child.call_deferred(current_world)
	current_world.SelectLevel.connect(_load_level)
	prints("CRAZY", finished_level, current_world)
	if finished_level > 0:
		all_level_stats.get_or_add(finished_level, strokes)
		UpdateMenuStats.emit(all_level_stats)
