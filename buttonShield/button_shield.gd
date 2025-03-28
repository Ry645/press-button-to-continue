extends Node2D
class_name ButtonShield


var storedBallAreas:Array[InteractableArea] = []

func _ready() -> void:
	$transform/boilSprite.animation = "default"
	
	GameGlobal.setCombatEnabled.connect(Callable(self, "onSetCombatEnabled"))
	
	onSetCombatEnabled(GameGlobal.combatEnabled)

func playAnimation(index:int):
	var theAnim:String = ""
	match index:
		0:
			theAnim = "default"
		1:
			theAnim = "active"
	
	$transform/boilSprite.play(theAnim)

func activateEffect():
	$transform/effect.stop()
	$transform/effect.play()


func tryHover(args:Array = []):
	var allBallAreas:Array[InteractableArea] = []
	for area:Area2D in $interactingArea.get_overlapping_areas():
		if area is InteractableArea && area.canHover(args):
			allBallAreas.append(area)
	
	if allBallAreas.size() == 0 && $transform/boilSprite.animation != "default":
		playAnimation(0)
	elif allBallAreas.size() != 0 && $transform/boilSprite.animation != "active":
		playAnimation(1)
	
	storedBallAreas = allBallAreas

func tryInteract(_args:Array = []):
	if storedBallAreas.size() > 0:
		SoundFX.playAudioPlayer(8)
		activateEffect()
	
	for area in storedBallAreas:
		GameGlobal.alterPatience.emit(-1.0)
		area.user.queue_free()

## opposite of ball ring
func onSetCombatEnabled(combatEnabled:bool):
	visible = combatEnabled
	process_mode = Node.PROCESS_MODE_DISABLED if !combatEnabled else Node.PROCESS_MODE_INHERIT
