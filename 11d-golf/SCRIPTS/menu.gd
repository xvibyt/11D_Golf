extends Node3D


@export var Levels: CanvasLayer

signal SelectLevel(selected_level: int)

func _ready() -> void:
	var MainScene = get_tree().current_scene
	MainScene.UpdateMenuStats.connect(_update_menu_stats)
	
	var env = get_tree().current_scene.get_node("WorldEnvironment")
	env.environment = load("res://ASSETS/menu_environment.tres")

func _update_menu_stats(level, strokes):
	prints("UPDATE:", level, strokes)
	printt(Levels, Levels.get_node(str(level)))
	var StrokesDisplay: Label = Levels.get_node(str(level)).get_node("StrokesAmount")
	StrokesDisplay.text = str(strokes)
	StrokesDisplay.add_theme_font_size_override("font_size", 32)
	

func _process(_delta: float) -> void:
	pass

func _on_level_selected(selected_level: int) -> void:
	SelectLevel.emit(selected_level)
