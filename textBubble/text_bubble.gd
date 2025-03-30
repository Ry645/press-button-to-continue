extends Control
class_name TextBubble

var textBuffer:String = ""
# characters per second
@export var textSpeed:float
# sounds per second
@export var soundSpeed:float

var timeSinceText:float = 0.0
var timeSinceSound:float = 0.0

@export var specialCharactersAndWaitTimes:Array[Array] = [
	[".", 0.6],
	[",", 0.2],
	[";", 0.4],
	["!", 0.6],
]

signal textDone

func _process(delta: float) -> void:
	# for debugging
	inputProcess()
	
	if textBuffer.length() == 0:
		return
	
	timeSinceSound += delta
	timeSinceText += delta
	
	addText()
	addSound()

func addText():
	# check text speed (invert)
	if timeSinceText < 1.0 / textSpeed:
		return
	timeSinceText = 0.0
	
	var character:String = textBuffer.substr(0, 1)
	$text.text += character
	
	for element in specialCharactersAndWaitTimes:
		if element[0] == character:
			timeSinceText -= element[1]
			# guarantees play sound
			# holy sh** that actually works
			timeSinceSound -= element[1] - (1.0 / soundSpeed - 1.0 / textSpeed)
	
	if textBuffer.length() == 1:
		textBuffer = ""
		textDone.emit()
	else:
		textBuffer = textBuffer.substr(1)

func addSound():
	# check sound speed (invert)
	if timeSinceSound < 1.0 / soundSpeed:
		return
	timeSinceSound = 0.0
	
	SoundFX.playAudioPlayer(10)

func startSpeech(text:String):
	$text.text = ""
	# prevents weird pause
	timeSinceText = 0.0
	timeSinceSound = 0.0
	
	textBuffer = text

func endSpeech():
	startSpeech("")

func setBubbleEnabled(enabled:bool):
	Util.setEnabled(self, enabled)

func setBubbleFlipped(flip:bool):
	if flip:
		$transform.scale.x = -1.0
		$text.position = Vector2(84.0, 87.0)
	else:
		$transform.scale.x = 1.0
		$text.position = Vector2(125.0, 87.0)

func inputProcess():
	if GameGlobal.debugMode && Input.is_action_just_pressed("ui_up") && get_tree().current_scene is TextBubble:
		startSpeech("need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here need a dispenser here")
	if GameGlobal.debugMode && Input.is_action_just_pressed("ui_down") && get_tree().current_scene is TextBubble:
		endSpeech()
