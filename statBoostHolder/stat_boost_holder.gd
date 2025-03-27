extends VBoxContainer

func _ready() -> void:
	GameGlobal.connect("ballCaught", Callable(self, "incStat"))
	GameGlobal.connect("ballLeftRing", Callable(self, "decStat"))

func incStat(ball:Ball):
	var color = ball.ballColor
	var node:StatBoostNode = matchColor(color)
	node.incrementStatBoost()

func decStat(ball:Ball):
	if ball.interactedWith:
		return
	
	var color = ball.ballColor
	var node:StatBoostNode = matchColor(color)
	node.decrementStatBoost()

func matchColor(color:String) -> Node:
	match color:
		"green":
			return $green
		"red":
			return $red
		"blue":
			return $blue
		"gray":
			return $gray
		"orange":
			return $orange
	
	return null
