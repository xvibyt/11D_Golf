extends Node2D


signal MinigameFinished(int)

@export var ObstaclePreset: Area2D
@export var ObstacleGoal: Node2D
@export var Ball: Area2D
@export var BallImage: AnimatedSprite2D
@export var PowerDisplay: Label
@export var Instruction: TextureRect

var power: float = 0.0
var powerfulness: float = 0.0
var minigame_running = true

func _ready() -> void:
	BallImage.play()
	Ball.area_entered.connect(_obstacle_hit)
	
	while minigame_running:
		var Obstacle = ObstaclePreset.duplicate()
		ObstaclePreset.get_parent().add_child(Obstacle)
		
		var tween = get_tree().create_tween()
		tween.tween_property(Obstacle, "position", ObstacleGoal.position, 3.0)
		tween.tween_callback(Obstacle.queue_free)
		
		var r = randf_range(0.6,2)
		await get_tree().create_timer(r).timeout

func _obstacle_hit(_hit_obstacle):
	minigame_running = false
	Instruction.texture = load("res://ASSETS/press_e.png")
	BallImage.stop()
	for tween in get_tree().get_processed_tweens():
		tween.kill()

func _input(event: InputEvent) -> void:
	if not minigame_running and event.is_action_pressed("E"):
		MinigameFinished.emit(power)

func wait_until_false(time):
	ongoing_delay = true
	await get_tree().create_timer(time).timeout
	ongoing_delay = false

var ongoing_delay = false
var in_Air
func _physics_process(delta: float) -> void:
	if minigame_running:
		print(power)
		if powerfulness >= 11.0:
			_obstacle_hit(null)
		power += delta * 5
		powerfulness += delta
		PowerDisplay.text = "%.1f" % powerfulness
	if Input.is_action_pressed("space"):
		if in_Air or ongoing_delay:
			return
		in_Air = true
		Ball.monitoring = false
		var tween = get_tree().create_tween()
		tween.tween_property(BallImage, "scale", Vector2(7.5,7.5), 0.2)
		tween.tween_property(BallImage, "scale", Vector2(5,5), 0.2).set_delay(0.1)
		await tween.finished
		wait_until_false(0.1)
		Ball.monitoring = true
		in_Air = false
		var tween2 = get_tree().create_tween()
		tween2.tween_property(BallImage, "scale", Vector2(4,4), 0.1)
		tween2.tween_property(BallImage, "scale", Vector2(5,5), 0.1)
		await tween2.finished
		
