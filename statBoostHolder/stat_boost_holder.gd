extends VBoxContainer

func _ready() -> void:
	GameGlobal.connect("ballCaught", Callable(self, "incStat"))
	GameGlobal.connect("ballLeftRing", Callable(self, "decStat"))
	GameGlobal.setPeaceMode.connect(Callable(self, "onSetPeaceMode"))
	GameGlobal.alterPatience.connect(Callable(self, "onAlterPatience"))

func incStat(ball:Ball):
	increaseDp(ball)
	
	var color = ball.ballColor
	var node:StatBoostNode = matchColor(color)
	node.incrementStatBoost()

func decStat(ball:Ball):
	if ball.interactedWith:
		return
	
	var color = ball.ballColor
	var node:StatBoostNode = matchColor(color)
	node.decrementStatBoost()

func matchColor(color:String) -> StatBoostNode:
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

func increaseDp(ball:Ball):
	var ballStruct:BallData.BallStruct = BallData.colorToStructGet(ball.ballColor)
	
	var multiplier:float = matchColor(ball.ballColor).statNodeRef.currentVal
	var dpInc = ballStruct.baseDp * max(1.0, multiplier * ballStruct.multiplierInfluence)
	if ball.xIsActive():
		dpInc *= 2.0
	GameGlobal.alterDP(dpInc * 2)

func onSetPeaceMode(mode:bool):
	Util.setEnabled(self, !mode)

func onAlterPatience(amount:float):
	if amount > 0.0:
		for child:StatBoostNode in get_children():
			child.decrementStatBoost()
