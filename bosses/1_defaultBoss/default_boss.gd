extends Node2D
class_name Boss

var spacePriority = 1

# main controller of event progression
var dialogueIndex:int = 0
@export var dialogueCharacter:StringName = "orangeGirl"
var dialogueArray:Array
var peaceMode:bool = false

var ballVolleyScene
@export var volleySpawnTime:float = 5.0

var volliesSincePatienceDecrease:int = 0
var buttonPresses:int = 0

@export var endingDialogueText:String = "die"

#@export var times:Array[float]

func _ready() -> void:
	dialogueArray = DialogueData.characterToDialogueGet(dialogueCharacter)
	ballVolleyScene = load(BossData.bossToBallVolleyPathGet(dialogueCharacter))
	setDialogue(dialogueIndex)
	
	GameGlobal.setPeaceMode.connect(Callable(self, "onSetPeaceMode"))
	GameGlobal.setCombatEnabled.connect(Callable(self, "onSetCombatEnabled"))
	
	# disables ball ring and balls and enables button shield
	GameGlobal.setCombatEnabled.emit(true)
	GameGlobal.setPeaceMode.emit(true)

func _process(delta: float) -> void:
	inputProcess()

@export var debugDialogueIndex = 0
func inputProcess():
	if GameGlobal.debugMode && Input.is_action_just_pressed("ui_up"):
		DialogueData.startUp()
		dialogueArray = DialogueData.characterToDialogueGet(dialogueCharacter)
		setDialogue(debugDialogueIndex)

func advanceDialogue():
	dialogueIndex += 1
	setDialogue(dialogueIndex)

func setDialogue(index:int):
	dialogueIndex = index
	
	if dialogueIndex >= dialogueArray.size() - 1:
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
	
	#important
	_specialEffects()

## special effects 
func _specialEffects():
	match dialogueIndex:
		0:
			$textBubble.position = Vector2(-797.0, -247.0)
			$textBubble.setBubbleFlipped(true)
		5:
			$betterLerpPositionOverTimeNode.setPositionToLerp(1)
		7:
			$betterLerpPositionOverTimeNode.setPositionToLerp(2)
			$textBubble.position = Vector2(163.0, -216.0)
			$textBubble.setBubbleFlipped(false)
		11:
			#early start
			$ballSpawnTimer.start(2.0)
			GameGlobal.setPeaceMode.emit(false)
	
	if dialogueArray[dialogueIndex] is String && dialogueArray[dialogueIndex] == endingDialogueText && peaceMode:
		endFight(2)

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

## 0 = try again, 1 = bad, 2 = good
func endFight(state:int):
	#TODO have dialogue moment
	
	GameGlobal.setPeaceMode.emit(false)
	GameGlobal.setCombatEnabled.emit(false)
	GameGlobal.fightEnd.emit(state)

#func checkEndFightPeaceMode():
	#if peaceMode && dialogueIndex >= dialogueArray.size() - 1:
		#endFight(2)

func _on_dialogue_wait_timeout() -> void:
	advanceDialogue()


func _on_ball_spawn_timer_timeout() -> void:
	$ballSpawnTimer.start(volleySpawnTime)
	
	if volliesSincePatienceDecrease >= 3:
		GameGlobal.setPeaceMode.emit(true)
		return
	
	# only stop at full health
	if $patienceBar/patience.currentVal >= $patienceBar/patience.maxVal:
		volliesSincePatienceDecrease += 1
	
	_spawnBallVolley()


func _on_patience_updated(currentVal: Variant, minVal: Variant, maxVal: Variant) -> void:
	if currentVal < 0:
		volliesSincePatienceDecrease = 0

func onSetPeaceMode(mode:bool):
	peaceMode = mode
	
	if mode:
		Util.setEnabled($patienceBar, false)
		Util.setEnabled($bossTimer, false)
	else:
		volliesSincePatienceDecrease = 0
		Util.setEnabled($patienceBar, true)
		Util.setEnabled($bossTimer, true)


func _on_timer_timeout() -> void:
	endFight(0)

func _on_patience_reached_zero() -> void:
	endFight(1)

func onSetCombatEnabled(enabled:bool):
	if !enabled:
		queue_free()
