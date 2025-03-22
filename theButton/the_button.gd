extends Node2D

signal pushed

@export var shopOpenTime:float = 2.0

var spacePriority = 1

func _ready() -> void:
	setPushed(false)

func _process(delta: float) -> void:
	if $timeHeld.active:
		if !GameGlobal.shopNodeRef.shopOpen && $timeHeld.currentVal >= shopOpenTime:
			GameGlobal.shopOpened.emit()

func spacePressed():
	setPushed(true)
	SoundFX.getLayerSoundNode(0).playSounds()
	
	$timeHeld.startTimer()

func spaceReleased():
	setPushed(false)
	pushed.emit()
	SoundFX.getLayerSoundNode(1).playSounds()
	
	$timeHeld.stopTimer()
	$timeHeld.reset(0.0)

func setPushed(a:bool):
	$transform/button.visible = !a
	$transform/pushedButton.visible = a
