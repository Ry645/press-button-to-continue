extends Control

var message:String = """Unlock:
{text} BALL X



Its multiplier
now increases
TWICE AS FAST"""

func _ready() -> void:
	GameGlobal.fightEnd.connect(Callable(self, "onFightEnd"))
	
	position = Vector2(1920.0, 32.0)
	
	visible = false

func onFightEnd(state:int):
	if state != 2:
		return
	
	visible = true
	
	var boss:Boss = get_tree().get_nodes_in_group("boss")[0]
	$panel/control/ball.play(boss.dialogueCharacter)
	
	var text:String = BallData.personToBallColor.get(boss.dialogueCharacter)
	text = text.to_upper()
	$panel/label.text = message.format({"text" : text})
	pass
