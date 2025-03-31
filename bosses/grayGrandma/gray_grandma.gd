# duplicate this scene and its script
# ShopData.shopItemData DONE
# DialogueData.startUp() DONE
# BossData.bossToBallVolleyPath NO

# self: boilSprite, dialogueCharacter
# regularSpecialEffects(), timerEndFX(), defeatFX(), peaceEndFX()
# lerpposition

extends "res://bosses/1_defaultBoss/default_boss.gd"

var NO_POLITICS:bool = false
var willDie:bool = false

func _ready() -> void:
	super._ready()
	
	if GameGlobal.debugMode:
		willDie = true

func regularSpecialEffects():
	match dialogueIndex:
		4:
			startBoss()
		21:
			if NO_POLITICS:
				advanceDialogue()

func timerEndFX():
	pass

func defeatFX():
	pass

func peaceEndFX():
	pass

func endFight(state:int):
	super.endFight(state)
	
	if state == 2:
		if GameGlobal.bossesDefeated.size() < 4:
			dialogueArray = DialogueData.grayGrandmaPityDialogue
			setDialogue(0)
		else:
			willDie = true

func dialogueDone():
	if fightState != 0 && fightState != 1:
		endGame()
	
	super.dialogueDone()

func endGame():
	if willDie:
		GameGlobal.heIsComing.emit(true)
	else:
		get_tree().change_scene_to_file("res://endings/good_ending.tscn")
