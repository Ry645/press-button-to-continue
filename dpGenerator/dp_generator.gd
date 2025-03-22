extends Node2D

signal updatedDPText(text)

func generateDP():
	var dp = getDPIncrement()
	GameGlobal.alterDP(dp)
	updatedDPText.emit("+" + str(dp))

func getDPIncrement():
	return 1
