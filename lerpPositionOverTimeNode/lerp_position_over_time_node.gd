extends Node2D

@export var moveTime:float = 1.0
@export var firstPosition:Vector2
@export var secondPosition:Vector2
@export var moveCurve:Curve

var targetPosition:Vector2
var beginPosition:Vector2

func _ready() -> void:
	$moveTimer.wait_time = moveTime
	get_parent().position = firstPosition
	targetPosition = firstPosition

func _physics_process(delta: float) -> void:
	if $moveTimer.is_stopped():
		get_parent().position = targetPosition
		return
	var weight:float = moveCurve.sample(($moveTimer.wait_time - $moveTimer.time_left) / $moveTimer.wait_time)
	get_parent().position = lerp(beginPosition, targetPosition, weight)

func setPositions(isFirst:bool):
	$moveTimer.start()
	if isFirst:
		targetPosition = firstPosition
	else:
		targetPosition = secondPosition
	
	beginPosition = get_parent().position
