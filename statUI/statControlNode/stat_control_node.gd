extends Control
class_name StatControlNode

@export var statNodeRef:StatNode

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# atuomatic assign statnode reference based on parent children
	if statNodeRef == null:
		for child in get_parent().get_children():
			if child is StatNode:
				statNodeRef = child
				break
	
	statNodeRef.updated.connect(Callable(self, "_onUpdate"))
	statNodeRef.reachedZero.connect(Callable(self, "_onZero"))

func _onUpdate(_currentVal, _minVal, _maxVal):
	pass

func _onZero():
	pass
