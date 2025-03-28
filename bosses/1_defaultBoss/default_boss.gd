extends Node2D
class_name Boss

var spacePriority = 1

var dialogueIndex:int = 0
@export var dialogueCharacter:StringName = "orangeGirl"
var dialogueArray:Array
#TODO implement later
var isFighting:bool = false

@export var ballType:StringName = "orangeBall"
var ballScene:PackedScene

func _ready() -> void:
	dialogueArray = DialogueData.characterToDialogueGet(dialogueCharacter)
	ballScene = load(ShopData.shopItemDataGet(ballType).itemScenePath)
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

func _spawnBall():
	var ball:Ball = ballScene.instantiate()
	ball.friendly = false
	if ball.centerPoint:
		ball.centerPoint = GameGlobal.buttonRef.get_node("buttonShield").global_position
	
	# change center variable for other inherited scripts
	# this spawns the ball into the scene in a random position
	GameGlobal.shopSpawnItem.emit(ball)


func _on_dialogue_wait_timeout() -> void:
	advanceDialogue()


func _on_ball_spawn_timer_timeout() -> void:
	_spawnBall()
