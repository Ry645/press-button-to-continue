extends Node2D

func _ready() -> void:
	GameGlobal.setCombatEnabled.connect(Callable(self, "setCombatMode"))

## sets process and visiblity
func setCombatMode(combatMode:bool):
	Util.setEnabled(self, !combatMode)
