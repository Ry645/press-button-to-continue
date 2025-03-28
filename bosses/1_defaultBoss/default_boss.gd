extends Node2D
class_name Boss

var spacePriority = 1

var dialogueIndex:int = 0
@export var dialogueCharacter:StringName = "orangeGirl"
var dialogueArray:Array
#TODO implement later
var isFighting:bool = false

var ballVolleyScene
@export var volleySpawnTime:float = 5.0

func _ready() -> void:
	dialogueArray = DialogueData.characterToDialogueGet(dialogueCharacter)
	ballVolleyScene = load(BossData.bossToBallVolleyPathGet(dialogueCharacter))
	advanceDialogue()
	enableCombat()
	#early start
	$ballSpawnTimer.start(2.0)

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

func _spawnBallVolley():
	var volley:BallVolley = ballVolleyScene.instantiate()
	#ball.friendly = false
	#if ball.centerPoint:
		#ball.centerPoint = GameGlobal.buttonRef.get_node("buttonShield").global_position
	#
	## change center variable for other inherited scripts
	## this spawns the ball into the scene in a random position
	
	GameGlobal.shopSpawnItem.emit(volley)


func _on_dialogue_wait_timeout() -> void:
	advanceDialogue()


func _on_ball_spawn_timer_timeout() -> void:
	$ballSpawnTimer.start(volleySpawnTime)
	_spawnBallVolley()
