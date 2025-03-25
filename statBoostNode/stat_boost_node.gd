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
	
	self_modulate = statColor
	
	incrementStatBoost()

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
	if GameGlobal.debugMode:
		return
	queue_free()

func _boostStat(stat):
	return stat;

func incrementStatBoost():
	$statNode.alter(1.0)
	
	$timer.start(timeLimit)
	labelState = LabelState.SCALE
	
	SoundFX.playAudioPlayer(5)

func decrementStatBoost():
	$statNode.alter(-1.0)
	
	$timer.start(timeLimit)
	labelState = LabelState.SHAKE
	
	SoundFX.playAudioPlayer(6)

func setLabelScale(theScale:float):
	$transform.scale = Vector2(theScale, theScale)

#func setLabelShake():
	#shakeAmount *= -1.0
	#$transform.position.x += shakeAmount
	#var previous:float = shakeAmount
	#shakeAmount += -shakeDecay * sign(shakeAmount)
	#if sign(previous) != sign(shakeAmount):
		#labelState = LabelState.STILL
		#$transform.position = $labelDefaultTransform.position

func _on_timer_timeout() -> void:
	decrementStatBoost()
