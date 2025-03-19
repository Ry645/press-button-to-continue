extends "res://statUI/statControlNode/stat_control_node.gd"

func _onUpdate(_currentVal, _minVal, _maxVal):
	$label.text = "DP: " + str(int(_currentVal))

func _onZero():
	pass

func alterDP(amount:float):
	$dpStat.alter(amount)
