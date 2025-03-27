extends Node2D
class_name BallRing

@onready var animated_sprite_2d: AnimatedSprite2D = %mainRing

var storedBallAreas:Array[InteractableArea] = []

func _ready() -> void:
	animated_sprite_2d.animation = "default"
	
	GameGlobal.setCombatEnabled.connect(Callable(self, "onSetCombatEnabled"))

func playAnimation(index:int):
	var theAnim:String = ""
	match index:
		0:
			theAnim = "default"
		1:
			theAnim = "active"
	
	animated_sprite_2d.play(theAnim)

func activateEffect():
	$effect.stop()
	$effect.play()

#CONTINUE
func tryHover(args:Array = []):
	var allBallAreas:Array[InteractableArea] = []
	for area:Area2D in $interactingArea.get_overlapping_areas():
		if area is InteractableArea && area.canHover(args):
			allBallAreas.append(area)
	
	if allBallAreas.size() == 0 && %mainRing.animation != "default":
		playAnimation(0)
	elif allBallAreas.size() != 0 && %mainRing.animation != "active":
		playAnimation(1)
	
	storedBallAreas = allBallAreas

func tryInteract(_args:Array = []):
	if storedBallAreas.size() > 0:
		SoundFX.playAudioPlayer(8)
	
	for area in storedBallAreas:
		area.interact([self])


func onSetCombatEnabled(combatEnabled:bool):
	visible = !combatEnabled
	process_mode = Node.PROCESS_MODE_DISABLED if combatEnabled else Node.PROCESS_MODE_INHERIT
