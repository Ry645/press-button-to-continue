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
var dialogueIndex:int = 0
var timeThreshold:float = 0.0

var SPEAKING:bool = false

func _ready() -> void:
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
	#if !$timer.is_stopped():
		#return
	
	if !SPEAKING || dialogueIndex >= dialogue.size():
		return
	
	elapsedTime += delta
	
	var timeAdd = 2.0
	if dialogueIndex < times.size():
		timeAdd = times[dialogueIndex]
	
	if elapsedTime > timeThreshold:
		#$timer.start()
		#SoundFX.getAudioPlayer(16).stream_paused = true
		#await $timer.timeout
		#SoundFX.getAudioPlayer(16).stream_paused = false
		
		%textBubble.setText(dialogue[dialogueIndex])
		timeThreshold = timeAdd
		dialogueIndex += 1
