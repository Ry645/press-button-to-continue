extends "res://statUI/statControlNode/stat_control_node.gd"

@onready var empty_meter: AnimatedSprite2D = %emptyMeter
@onready var filled_meter: AnimatedSprite2D = %filledMeter

var chargeToProgress:Dictionary[int, float] = {
	0 : 0.0,
	1 : 0.31,
	2 : 0.46,
	3 : 0.6,
	4 : 0.712,
	5 : 1.0,
	6 : 1.0,
}

var resetting:bool = false

func _ready() -> void:
	super._ready()
	
	position = Vector2(200.0, 0.0)
	
	filled_meter.set_instance_shader_parameter("topToBottom", false)
	filled_meter.set_instance_shader_parameter("progress", 0.0)
	filled_meter.set_instance_shader_parameter("leftUpMostPoint", Vector2(0.0, 256.0))
	filled_meter.set_instance_shader_parameter("rightDownMostPoint", Vector2(511.0, 383.0))
	
	empty_meter.stop()
	filled_meter.stop()
	
	empty_meter.play()
	filled_meter.play()

func _physics_process(delta: float) -> void:
	#if resetting:
		#$chargeMeterStat.alter(-8.0 * delta)
	pass

func _onUpdate(_currentVal, _minVal, _maxVal):
	setChargeProgress(chargeToProgress.get(int(_currentVal)))

func setChargeProgress(progress:float):
	filled_meter.set_instance_shader_parameter("progress", progress)

func resetToZero():
	resetting = true

func _onZero():
	resetting = false
