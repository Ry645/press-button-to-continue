# button can skip speech

class_name DialogueData

static var ellipsisSpeeds:Vector2 = Vector2(3.0, 3.0)

static var characterToDialogue:Dictionary[StringName, Array] = {}
	#"orangeGirl" : SpeechStruct.new(
		#
	#),
	#"greenGuy" : ItemStruct.new("JEREMIAH", 2000.0, "res://shopItemSprites/z_greenGuy.tscn", ""),
	#"redGuy" : ItemStruct.new("AIDEN", 3000.0, "res://shopItemSprites/z_redGuy.tscn", ""),
	#"blueMom" : ItemStruct.new("SUSAN", 4000.0, "res://shopItemSprites/z_blueMom.tscn", ""),
	#"grayGrandma" : ItemStruct.new("LINDA", 5000.0, "res://shopItemSprites/z_grayGrandma.tscn", ""),
	#
#}

static func characterToDialogueGet(key:StringName) -> Array:
	return characterToDialogue.get(key).duplicate()

static func startUp():
	convertToUsableArray(orangeGirlDialogue)
	characterToDialogue.clear()
	characterToDialogue.get_or_add(keys[0], orangeGirlDialogue)

static func convertToUsableArray(array:Array):
	for i in range(array.size()):
		if array[i] is String && array[i] == "...":
			SpeechStruct.new(array[i], ellipsisSpeeds)
		
		if array[i] is String:
			array[i] = SpeechStruct.new(array[i])

class SpeechStruct:
	var text:String
	var textAndSoundSpeeds:Vector2
	var willContinueText:bool
	var continueWaitTime:float
	var flipBubble:bool
	
	@warning_ignore("shadowed_variable")
	func _init(text:String,
		textAndSoundSpeeds:Vector2 = Vector2(40.0, 20.0),
		willContinueText:bool = false,
		continueWaitTime:float = 0.75,
		flipBubble:bool = false
	) -> void:
		
		self.text = text
		self.willContinueText = willContinueText
		self.continueWaitTime = continueWaitTime
		self.flipBubble = flipBubble
	
	func duplicate() -> SpeechStruct:
		return SpeechStruct.new(text, textAndSoundSpeeds, willContinueText, continueWaitTime, flipBubble)

## contains keys in order
static var keys:Array[StringName] = [
	"orangeGirl",
	"greenGuy",
	"redGuy",
	"blueMom",
	"grayGrandma",
]

#CONTINUE
## contains speech structs and floats
## regular strings will be converted to default speech structs on class startUp 
## speech struct means regular speech
## float means disabling the speech bubble and waiting the float time to progress
static var orangeGirlDialogue:Array = [
	2.0, # 0
	SpeechStruct.new("Willow?", Vector2(40.0, 20.0), false, 0.0, true),
	2.0,
	SpeechStruct.new("Are you there?", Vector2(40.0, 20.0), false, 0.0, true),
	1.0,
	2.0, # 5
	2.0,
	2.0, # 7
	2.0,
	"Um...",
	1.0,
	1.0, # 11
	"Hi, I know you’ve been busy working, but,",
	"It’s been a little... while since you left your room.",
	"I’m worried for you, you know?",
	"You haven’t come downstairs for anything, even dinner.",
	"You used to love what Mom made, but now...",
	"...",
	"Never mind.",
	"Is there anything I can do to help you?",
	"You’re so focused on the computer; surely there’s something I can help with.",
	"No?",
	"...",
	"Alright.",
	"...",
	"die",
]















	
