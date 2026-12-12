extends Node3D


signal SelectLevel(selected_level: int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var env = get_tree().current_scene.get_node("WorldEnvironment")
	env.environment = load("res://ASSETS/menu_environment.tres")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_level_selected(selected_level: int) -> void:
	SelectLevel.emit(selected_level)
	pass # Replace with function body.
