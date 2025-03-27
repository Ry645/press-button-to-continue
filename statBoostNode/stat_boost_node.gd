extends "res://statUI/statControlNode/stat_control_node.gd"
class_name StatBoostNode

@export var statColor:Color = Color(1.0, 1.0, 1.0)
@export var timeLimit:float = 5.0
@export var timeToScaleCurve:Curve

enum LabelState {
	STILL, SCALE, SHAKE
}
var labelState:int = LabelState.STILL

func _ready() -> void:
	super._ready()
	
	%label.self_modulate = statColor
	
	setVisiblity(false)

func _process(delta: float) -> void:
	var value = (timeLimit - $timer.time_left)
	value = timeToScaleCurve.sample(value)
	
	if labelState == LabelState.SCALE:
		setLabelScale(value)
	elif labelState == LabelState.SHAKE:
		$transform/shakeParentNode.applyShake()
		labelState = LabelState.STILL
		setLabelScale(1.0)
	
	if GameGlobal.debugMode && Input.is_action_just_pressed("ui_up"):
		incrementStatBoost()
	if GameGlobal.debugMode && Input.is_action_just_pressed("ui_down"):
		decrementStatBoost()

func _onUpdate(_currentVal, _minVal, _maxVal):
	%label.text = "x" + str(int(_currentVal))

func _onZero():
	#if GameGlobal.debugMode:
		#return
	$disappearTimer.start()

func _boostStat(stat):
	return stat;

func incrementStatBoost():
	$statNode.alter(1.0)
	
	$timer.start(timeLimit)
	labelState = LabelState.SCALE
	
	# already taken up by ball ring
	#SoundFX.playAudioPlayer(5)
	
	setVisiblity(true)
	$disappearTimer.stop()

func decrementStatBoost():
	$statNode.alter(-1.0)
	
	$timer.start(timeLimit)
	labelState = LabelState.SHAKE
	
	if %label.self_modulate.a > 0.0:
		SoundFX.playAudioPlayer(6)

func setLabelScale(theScale:float):
	$transform.scale = Vector2(theScale, theScale)

func setVisiblity(yes:bool):
	if yes:
		%label.self_modulate.a = 1.0
	else:
		%label.self_modulate.a = 0.0


func _on_disappear_timer_timeout() -> void:
	setVisiblity(false)
