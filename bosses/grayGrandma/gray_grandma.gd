# duplicate this scene and its script
# ShopData.shopItemData DONE
# DialogueData.startUp() DONE
# BossData.bossToBallVolleyPath NO

# self: boilSprite, dialogueCharacter
# regularSpecialEffects(), timerEndFX(), defeatFX(), peaceEndFX()
# lerpposition

extends "res://bosses/1_defaultBoss/default_boss.gd"

var NO_POLITICS:bool = false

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
