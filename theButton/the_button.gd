extends Node2D

signal pushed

var spacePriority = 0

func _ready() -> void:
	setPushed(false)

func spacePressed():
	setPushed(true)

func spaceReleased():
	setPushed(false)
	pushed.emit()

func setPushed(a:bool):
	$transform/button.visible = !a
	$transform/pushedButton.visible = a
