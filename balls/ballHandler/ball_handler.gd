extends Node2D

func _ready() -> void:
	GameGlobal.setCombatEnabled.connect(Callable(self, "setCombatMode"))

## sets process and visiblity
func setCombatMode(combatMode:bool):
	Util.setEnabled(self, !combatMode)
	await get_tree().physics_frame
	Util.setEnabled(self, !combatMode)
