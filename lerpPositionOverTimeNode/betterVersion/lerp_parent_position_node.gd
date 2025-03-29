extends Node2D

@export var moveTimeArr:Array[float]
@export var positionArr:Array[Vector2]
@export var positionIndex:int = 0
@export var moveCurve:Curve

var targetPosition:Vector2
var beginPosition:Vector2

func _ready() -> void:
	$moveTimer.wait_time = moveTimeArr[positionIndex]
	get_parent().position = positionArr[positionIndex]
	targetPosition = positionArr[positionIndex]

func _physics_process(delta: float) -> void:
	if $moveTimer.is_stopped():
		get_parent().position = targetPosition
		return
	var weight:float = moveCurve.sample(($moveTimer.wait_time - $moveTimer.time_left) / $moveTimer.wait_time)
	get_parent().position = lerp(beginPosition, targetPosition, weight)

func setPositionToLerp(index:int):
	positionIndex = index
	$moveTimer.start(moveTimeArr[index % moveTimeArr.size()])
	targetPosition = positionArr[index]
	beginPosition = get_parent().position

func advancePosition():
	if positionIndex >= positionArr.size() - 1:
		print(self, "reached end of positionArr")
		return
	
	setPositionToLerp(positionIndex + 1)
