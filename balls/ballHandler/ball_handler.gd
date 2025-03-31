extends Node2D

func _ready() -> void:
	GameGlobal.setCombatEnabled.connect(Callable(self, "setCombatMode"))
	GameGlobal.heIsComing.connect(Callable(self, "yeahOkay"))

## sets process and visiblity
func setCombatMode(combatMode:bool):
	Util.setEnabled(self, !combatMode)

func yeahOkay(yuhuh:bool):
	Util.setEnabled(self, !yuhuh)
	await get_tree().physics_frame
	Util.setEnabled(self, !yuhuh)
