extends Node2D
class_name Boss

var spacePriority = 1

var dialogueIndex:int = 0
@export var dialogueCharacter:StringName = "orangeGirl"
var dialogueArray:Array

func _ready() -> void:
	dialogueArray = DialogueData.characterToDialogueGet(dialogueCharacter)
	advanceDialogue()
	enableCombat()

## disables ball ring and balls and enables button shield
func enableCombat():
	GameGlobal.setCombatEnabled.emit(true)

func advanceDialogue():
	if dialogueIndex >= dialogueArray.size():
		$textBubble.setBubbleEnabled(false)
		return
	
	# wait for timer end
	if !$dialogueWait.is_stopped():
		return
	
	var element = dialogueArray[dialogueIndex]
	
	if element is DialogueData.SpeechStruct:
		$textBubble.setBubbleEnabled(true)
		$textBubble.startSpeech(element.text)
	elif element is float && !GameGlobal.debugMode:
		$textBubble.setBubbleEnabled(false)
		$dialogueWait.start(element)
	
	dialogueIndex += 1

func spacePressed():
	advanceDialogue()

func spaceReleased():
	pass


func _on_dialogue_wait_timeout() -> void:
	advanceDialogue()
