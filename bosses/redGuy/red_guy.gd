# duplicate this scene and its script
# ShopData.shopItemData DONE
# DialogueData.startUp() DONE
# BossData.bossToBallVolleyPath NO

# self: boilSprite, dialogueCharacter
# regularSpecialEffects(), timerEndFX(), defeatFX(), peaceEndFX()
# lerpposition

extends "res://bosses/1_defaultBoss/default_boss.gd"

func regularSpecialEffects():
	match dialogueIndex:
		1:
			startBoss()

func timerEndFX():
	pass

func defeatFX():
	pass

func peaceEndFX():
	pass
