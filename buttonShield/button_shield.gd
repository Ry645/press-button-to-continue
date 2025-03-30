extends Node2D
class_name ButtonShield


var storedBallAreas:Array[InteractableArea] = []

var peaceMode:bool
var buttonPressesInPeaceMode:int

func _ready() -> void:
	$transform/boilSprite.animation = "default"
	
	GameGlobal.setCombatEnabled.connect(Callable(self, "onSetCombatEnabled"))
	GameGlobal.setPeaceMode.connect(Callable(self, "onSetPeaceMode"))
	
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
	#HACK
	if get_tree().get_nodes_in_group("boss").size() == 0:
		return
	
	var boss:Boss = get_tree().get_nodes_in_group("boss")[0]
	if peaceMode && boss.bossStart && boss.fightState == 0:
		buttonPressesInPeaceMode += 1
		$peaceModeButtonTimer.start()
		if buttonPressesInPeaceMode >= 10:
			#SOUND
			GameGlobal.setPeaceMode.emit(false)
			GameGlobal.alterPatience.emit(-70.0)
		
		return
	
	if storedBallAreas.size() > 0:
		SoundFX.playAudioPlayer(13)
		activateEffect()
	
	for area in storedBallAreas:
		GameGlobal.alterPatience.emit(-1.0)
		area.user.queue_free()

## opposite of ball ring
func onSetCombatEnabled(combatEnabled:bool):
	Util.setEnabled(self, combatEnabled)
	if combatEnabled:
		pass
	else:
		storedBallAreas.clear()

func onSetPeaceMode(mode:bool):
	peaceMode = mode
	
	if mode:
		buttonPressesInPeaceMode = 0
	else:
		SoundFX.playAudioPlayer(12)


func _on_peace_mode_button_timer_timeout() -> void:
	buttonPressesInPeaceMode = 0
