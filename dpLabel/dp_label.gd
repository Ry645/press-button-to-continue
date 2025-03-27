extends "res://statUI/statControlNode/stat_control_node.gd"
class_name DpLabel

@export var visibleOnStart = true
@export var revealOnPage = 1

func _ready() -> void:
	super._ready()
	
	visible = visibleOnStart

func _onUpdate(_currentVal, _minVal, _maxVal):
	$label.text = "DP: " + str(int(_currentVal))

func _onZero():
	pass

func alterDP(amount:float):
	$dpStat.alter(amount)
	
	#SoundFX.playAudioPlayer(4)

func setVisibleOnPage(page:int):
	if page == revealOnPage:
		visible = true
		SoundFX.playAudioPlayer(0)
