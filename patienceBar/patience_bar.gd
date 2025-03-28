extends "res://statUI/statControlNode/stat_control_node.gd"

func _ready() -> void:
	GameGlobal.alterPatience.connect(Callable(self, "onAlterPatience"))

func onAlterPatience(amount:float):
	$patience.alter(amount)

func _onUpdate(_currentVal, _minVal, _maxVal):
	$transform/fill.set_instance_shader_parameter("progress", $patience.currentVal / $patience.maxVal)

func _onZero():
	GameGlobal.bossDefeated.emit(false)
