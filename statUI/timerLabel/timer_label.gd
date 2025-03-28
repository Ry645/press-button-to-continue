extends Node
class_name TimerLabel

@export var timeInSeconds:float = 5.0

signal timerEnd

func _ready() -> void:
	$timer.start(timeInSeconds)

func _physics_process(delta: float) -> void:
	$label.text = TimerGame.convertTimeSecondsToString($timer.time_left)



func _on_timer_timeout() -> void:
	$label.text = TimerGame.convertTimeSecondsToString(0.0)
	timerEnd.emit()
