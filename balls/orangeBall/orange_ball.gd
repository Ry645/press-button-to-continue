extends "res://balls/defaultBall/default_ball.gd"

@export var timerRange:Vector2 = Vector2(1.0, 3.0)
@export var centerPoint:Vector2 = Vector2(960.0, 270.0)

func _ready() -> void:
	super._ready()
	
	var directionToPoint:Vector2 = (centerPoint - global_position).normalized()
	velocity = directionToPoint * speed

func reflectBall(n:Vector2):
	velocity = -velocity
	$shootTimer.start(randf_range(timerRange.x, timerRange.y))

func _physics_process(delta: float) -> void:
	if !$shootTimer.is_stopped():
		return
	
	super._physics_process(delta)
