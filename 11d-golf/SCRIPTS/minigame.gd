extends Node2D


signal MinigameFinished(int)

@export var ObstaclePreset: Area2D
@export var ObstacleGoal: Node2D
@export var Ball: Area2D
@export var BallImage: AnimatedSprite2D

var power: float = 0.0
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
		
		var r = randf_range(0.8,2)
		await get_tree().create_timer(r).timeout

func _obstacle_hit(_hit_obstacle):
	minigame_running = false
	BallImage.stop()
	for tween in get_tree().get_processed_tweens():
		tween.kill()

func _input(event: InputEvent) -> void:
	if not minigame_running and event.is_action_pressed("E"):
		MinigameFinished.emit(power)

var in_Air
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("space"):
		if in_Air:
			return
		in_Air = true
		Ball.monitoring = false
		var tween = get_tree().create_tween()
		tween.tween_property(BallImage, "scale", Vector2(7.5,7.5), 0.2)
		tween.tween_property(BallImage, "scale", Vector2(5,5), 0.2).set_delay(0.1)
		await tween.finished
		in_Air = false
		Ball.monitoring = true
		var tween2 = get_tree().create_tween()
		tween2.tween_property(BallImage, "scale", Vector2(4,4), 0.1)
		tween2.tween_property(BallImage, "scale", Vector2(5,5), 0.1)
		await tween2.finished
	if minigame_running:
		power += delta * 3

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var g := $GameArea
	#g.rotate(delta)
	pass
