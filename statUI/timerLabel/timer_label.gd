extends StatControlNode
class_name StatLabel

func _ready() -> void:
	statNodeRef = GameGlobal.game_timer
	
	statNodeRef.updated.connect(Callable(self, "_onUpdate"))
	statNodeRef.reachedZero.connect(Callable(self, "_onZero"))

func _onUpdate(_currentVal, _minVal, _maxVal):
	$label.text = (statNodeRef as TimerGame).giveTimeString()
