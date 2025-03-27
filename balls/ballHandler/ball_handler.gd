extends Node2D

func _ready() -> void:
	GameGlobal.setCombatEnabled.connect(Callable(self, "setCombatMode"))

## sets process and visiblity
func setCombatMode(combatMode:bool):
	visible = !combatMode
	process_mode = Node.PROCESS_MODE_DISABLED if combatMode else Node.PROCESS_MODE_INHERIT
