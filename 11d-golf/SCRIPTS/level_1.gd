extends Node3D


@export var Cam: Camera3D
@export var Ball: RigidBody3D
@export var Goal: Area3D

signal LevelFinished

var current_strokes = 0

func _ready() -> void:
	Cam.make_current()
	Goal.body_entered.connect(_goal_reached)
	Ball.AddStroke.connect(_add_stroke)

func _add_stroke():
	current_strokes += 1
	print(current_strokes)

func _goal_reached(touched_object):
	if not touched_object == Ball:
		return
	Ball.linear_velocity = Vector3.ZERO
	print("Goal!!!")
	await get_tree().create_timer(2).timeout
	LevelFinished.emit(1, current_strokes)


func _process(_delta: float) -> void:
	pass
