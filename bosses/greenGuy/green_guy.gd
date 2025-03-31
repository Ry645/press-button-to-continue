# duplicate this scene and its script
# ShopData.shopItemData
# DialogueData.startUp()
# BossData.bossToBallVolleyPath

# self: boilSprite, dialogueCharacter
# regularSpecialEffects(), timerEndFX(), defeatFX(), peaceEndFX()
# lerpposition

extends "res://bosses/1_defaultBoss/default_boss.gd"

func regularSpecialEffects():
	match dialogueIndex:
		5:
			startBoss()
		9:
			willCutNextLineOff = true
		14:
			willCutNextLineOff = true

func timerEndFX():
	pass

func defeatFX():
	pass

func peaceEndFX():
	match dialogueIndex:
		2:
			willCutNextLineOff = true
