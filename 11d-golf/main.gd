extends Node3D


@export var Worlds: Array[PackedScene]
var main_menu
var current_level

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	main_menu = preload("res://WORLDS/menu.tscn").instantiate()
	add_child(main_menu)
	main_menu.SelectLevel.connect(test)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func test(test):
	$WorldEnvironment.environment = load("res://ASSETS/def_environment.tres")
	print("test")
