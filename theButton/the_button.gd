extends Node2D

signal pushed

var spacePriority = 0

func _ready() -> void:
	setPushed(false)

func spacePressed():
	setPushed(true)
	SoundFX.getLayerSoundNode(0).playSounds()

func spaceReleased():
	setPushed(false)
	pushed.emit()
	SoundFX.getLayerSoundNode(1).playSounds()

func setPushed(a:bool):
	$transform/button.visible = !a
	$transform/pushedButton.visible = a
