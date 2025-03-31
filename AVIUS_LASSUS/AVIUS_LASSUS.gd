extends Node2D

var elapsedTime:float = 0.0

@export var times:Array[float] = [
	1.174,
	2.5,
	4.5,
	7.0,
	9.75,
	12.45,
	13.05,
	15.7,
	17.95,
	20.08,
	20.360,
	23.56,
	25.75,
	27.75,
	30.36,
	36.109,
	37.573,
	40.112,
]
var dialogue:Array
var dialogueIndex:int = 15
var timeThreshold:float = 0.0

var SPEAKING:bool = false
var WORKING:bool = false

func _ready() -> void:
	if dialogueIndex != 0:
		elapsedTime = times[dialogueIndex]
	self_modulate.a = 0.0
	
	$node2d/boilSprite.stop()
	$node2d/textBubble/transform/animatedSprite2d.stop()
	%textBubble.visible = false
	dialogue = DialogueData.AVIUS_LASSUS_THAT_IS_MY_NAME
	#await get_tree().create_timer(5.0).timeout
	SoundFX.playAudioPlayer(16)
	%textBubble.visible = true
	SPEAKING = true

# TODO change later to single words
func _physics_process(delta: float) -> void:
	$background.self_modulate.a = clampf((elapsedTime - 15.0) / 30.0, 0.0, 1.0)
	#if elapsedTime >= 45.0:
		#$background.self_modulate.a = 1.0
	#if !$timer.is_stopped():
		#return
	
	if !SPEAKING:
		return
	
	elapsedTime += delta
	
	if WORKING:
		return
	
	if dialogueIndex > dialogue.size():
		WORKING = true
		activateWork()
	
	var timeSet
	if dialogueIndex < times.size():
		timeSet = times[dialogueIndex]
	
	if elapsedTime > timeThreshold:
		#$timer.start()
		#SoundFX.getAudioPlayer(16).stream_paused = true
		#await $timer.timeout
		#SoundFX.getAudioPlayer(16).stream_paused = false
		
		if dialogueIndex >= dialogue.size():
			dialogueIndex += 1
			return
		
		%textBubble.setText(dialogue[dialogueIndex])
		timeThreshold = timeSet
		dialogueIndex += 1

func activateWork():
	%textBubble.setText("")
	addWork()
	$workTimer.start()
	$timeInWork.start()


func _on_work_timer_timeout() -> void:
	addWork()

func addWork():
	$node2d/textBubble/text.text += "WORK "
	SoundFX.playAudioPlayer(17)
	$workTimer.start($workTimer.wait_time / 1.1)
	if $workTimer.wait_time < 0.01:
		$workText.text += "WORK "
	if $workTimer.wait_time < 0.001:
		$workText.text += "WORK "
