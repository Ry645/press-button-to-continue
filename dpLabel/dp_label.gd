extends "res://statUI/statControlNode/stat_control_node.gd"

func _onUpdate(_currentVal, _minVal, _maxVal):
	$label.text = str(int(_currentVal))

func _onZero():
	pass
