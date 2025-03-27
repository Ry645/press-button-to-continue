extends Node2D
class_name Boss

func _ready() -> void:
	enableCombat()

## disables ball ring and balls and enables button shield
func enableCombat():
	GameGlobal.setCombatEnabled.emit(true)
