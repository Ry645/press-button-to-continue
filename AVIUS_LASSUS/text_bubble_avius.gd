extends "res://textBubble/text_bubble.gd"

func _process(delta: float) -> void:
	inputProcess()

func addText():
	var spaceIndex:int = textBuffer.find(" ")
	var character:String
	if spaceIndex != -1:
		character = textBuffer.substr(0, spaceIndex + 1)
	else:
		character = textBuffer
	
	$text.text += character

func setText(text:String):
	$text.text = text

func addSound():
	pass

func endSpeech():
	startSpeech("")
