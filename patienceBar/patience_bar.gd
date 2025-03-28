extends "res://statUI/statControlNode/stat_control_node.gd"

func _ready() -> void:
	super._ready()
	
	GameGlobal.alterPatience.connect(Callable(self, "onAlterPatience"))

func onAlterPatience(amount:float):
	$patience.alter(amount)
	#print($patience.currentVal)

func _onUpdate(_currentVal, _minVal, _maxVal):
	$transform/fill.set_instance_shader_parameter("progress", $patience.currentVal / $patience.maxVal)

func _onZero():
	GameGlobal.bossDefeated.emit(false)
