extends "res://statUI/statControlNode/stat_control_node.gd"
class_name DpLabel

@export var visibleOnStart = true
@export var revealOnPage = 1

var debugDp:float = 5000000000.0

func _ready() -> void:
	super._ready()
	
	visible = visibleOnStart
	
	if GameGlobal.debugMode:
		$dpStat.reset(debugDp)
	
	GameGlobal.setPeaceMode.connect(Callable(self, "onSetPeaceMode"))
	GameGlobal.heIsComing.connect(Callable(self, "whenHeIsComing"))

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

func onSetPeaceMode(mode:bool):
	Util.setEnabled(self, !mode)

func whenHeIsComing(yes:bool):
	if yes:
		Util.setEnabled(self, false)
		# needed to fix bug
		await get_tree().physics_frame
		Util.setEnabled(self, false)
	else:
		Util.setEnabled(self, true)
