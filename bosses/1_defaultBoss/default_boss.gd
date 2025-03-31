extends Node2D
class_name Boss

var spacePriority = 1

# main controller of event progression
var dialogueIndex:int = 0
@export var dialogueCharacter:StringName = "orangeGirl"
var willCutNextLineOff:bool = false
var dialogueArray:Array
var peaceMode:bool = false
var fightState:int = 0
var bossStart:bool = false

var ballVolleyScene
@export var volleySpawnTime:float = 5.0
@export var oneVolley:bool = false

var buttonPresses:int = 0

func _ready() -> void:
	dialogueArray = DialogueData.characterToDialogueGet(dialogueCharacter)
	ballVolleyScene = load(BossData.bossToBallVolleyPathGet(dialogueCharacter))
	setDialogue(dialogueIndex)
	
	
	GameGlobal.setPeaceMode.connect(Callable(self, "onSetPeaceMode"))
	GameGlobal.setCombatEnabled.connect(Callable(self, "onSetCombatEnabled"))
	GameGlobal.alterPatience.connect(Callable(self, "onAlterPatience"))
	
	# disables ball ring and balls and enables button shield
	GameGlobal.setCombatEnabled.emit(true)
	# start simple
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
	print(dialogueIndex)
	
	dialogueIndex += 1
	var advanced = setDialogue(dialogueIndex)
	if !advanced && dialogueIndex > 0:
		dialogueIndex -= 1

func setDialogue(index:int) -> bool:
	dialogueIndex = index
	
	if dialogueIndex > dialogueArray.size() - 1:
		$textBubble.setBubbleEnabled(false)
		dialogueDone()
		return false
	
	# wait for timer end
	if !$dialogueWait.is_stopped():
		return false
	
	var element = dialogueArray[dialogueIndex]
	
	if element is DialogueData.SpeechStruct:
		$textBubble.setBubbleEnabled(true)
		$textBubble.startSpeech(element.text)
	elif element is float && !GameGlobal.debugMode:
		$textBubble.setBubbleEnabled(false)
		$dialogueWait.start(element)
	
	#important
	_specialEffects()
	
	return true

## special effects 
func _specialEffects():
	match fightState:
		0:
			regularSpecialEffects()
		1:
			timerEndFX()
		2:
			defeatFX()
		3:
			peaceEndFX()

func regularSpecialEffects():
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
			startBoss()

func timerEndFX():
	pass

func defeatFX():
	pass

func peaceEndFX():
	match dialogueIndex:
		18:
			willCutNextLineOff = true
		24:
			willCutNextLineOff = true

func spacePressed():
	advanceDialogue()

func spaceReleased():
	pass

func _spawnBallVolley():
	var volley:BallVolley = ballVolleyScene.instantiate()
	GameGlobal.shopSpawnItem.emit(volley)

func startBoss():
	$ballSpawnTimer.start(0.0)
	$peaceTimer.start()
	bossStart = true
	GameGlobal.setPeaceMode.emit(false)

## 1 = try again, 2 = bad, 3 = good
func endFight(state:int):
	fightState = state
	$bossTimer/timerLabel.setTimerPaused(true)
	$ballSpawnTimer.stop()
	
	for node in get_tree().get_nodes_in_group("ballVolley"):
		node.queue_free()
	
	match state:
		1:
			dialogueArray = DialogueData.getTimerEndDialogue(dialogueCharacter)
		2:
			dialogueArray = DialogueData.getDefeatDialogue(dialogueCharacter)
		3:
			dialogueArray = DialogueData.getPeaceDialogue(dialogueCharacter)
	
	setDialogue(0)

## usually ends something
func dialogueDone():
	if fightState == 0:
		if peaceMode:
			endFight(3)
		return
	
	GameGlobal.setPeaceMode.emit(false)
	GameGlobal.setCombatEnabled.emit(false)
	GameGlobal.fightEnd.emit(fightState)

func _on_dialogue_wait_timeout() -> void:
	advanceDialogue()


func _on_ball_spawn_timer_timeout() -> void:
	if !oneVolley:
		$ballSpawnTimer.start(volleySpawnTime)
	
	_spawnBallVolley()

func onSetPeaceMode(mode:bool):
	peaceMode = mode
	
	if mode:
		for node in get_tree().get_nodes_in_group("ballVolley"):
			node.queue_free()
		Util.setEnabled($patienceBar, false)
		Util.setEnabled($bossTimer, false)
	else:
		$peaceTimer.start()
		$ballSpawnTimer.start()
		Util.setEnabled($patienceBar, true)
		Util.setEnabled($bossTimer, true)


func _on_timer_timeout() -> void:
	SoundFX.playAudioPlayer(15)
	endFight(1)

func _on_patience_reached_zero() -> void:
	SoundFX.playAudioPlayer(14)
	endFight(2)

func onSetCombatEnabled(enabled:bool):
	if !enabled:
		queue_free()


func _on_peace_timer_timeout() -> void:
	GameGlobal.setPeaceMode.emit(true)

func onAlterPatience(alter:float):
	if alter < 0.0 && !peaceMode:
		$peaceTimer.stop()


func _on_patience_reached_max() -> void:
	if $peaceTimer.is_stopped() && !peaceMode:
		$peaceTimer.start()


func _on_text_bubble_text_done() -> void:
	if willCutNextLineOff:
		willCutNextLineOff = false
		await get_tree().create_timer(0.5).timeout
		advanceDialogue()
