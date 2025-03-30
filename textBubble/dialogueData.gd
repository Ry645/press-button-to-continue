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

static var characterToTimerEndDialogue:Dictionary[StringName, Array]
static var characterToDefeatDialogue:Dictionary[StringName, Array]
static var characterToPeaceDialogue:Dictionary[StringName, Array]

static func characterToDialogueGet(key:StringName) -> Array:
	return characterToDialogue.get(key)

static func getDefeatDialogue(key:StringName) -> Array:
	return characterToDefeatDialogue.get(key)

static func getPeaceDialogue(key:StringName) -> Array:
	return characterToPeaceDialogue.get(key)

static func getTimerEndDialogue(key:StringName) -> Array:
	return characterToTimerEndDialogue.get(key)

static func startUp():
	startUpDictionary(characterToDialogue, [orangeGirlDialogue, greenGuyGeneralDialogue[0]])
	startUpDictionary(characterToTimerEndDialogue, [orangeGirlTimerEndDialogue, greenGuyGeneralDialogue[1]])
	startUpDictionary(characterToDefeatDialogue, [orangeGirlDefeatDialogue, greenGuyGeneralDialogue[2]])
	startUpDictionary(characterToPeaceDialogue, [orangeGirlPeaceDialogue, greenGuyGeneralDialogue[3]])

static func startUpDictionary(dictionary:Dictionary, dialogueArgs:Array[Array]):
	for i in range(dialogueArgs.size()):
		convertToUsableArray(dialogueArgs[i])
		dictionary.get_or_add(keys[i], dialogueArgs[i])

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
	1.0,
	2.0, # 7
	1.0,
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
	"You’re so focused on the computer; surely you're struggling with something.",
	"No?",
	"...",
	"Alright.",
	"...",
]

static var orangeGirlTimerEndDialogue:Array = [
	1.0,
	"Well, I have to go now.",
	"Sorry if I bothered you.",
	"I'll check up on you later, okay?",
]

static var orangeGirlDefeatDialogue:Array = [
	2.0,
	"...",
	"Why?",
	"Why do you do this to yourself?",
	"...",
	"I don't understand.",
	"...",
	"I just don't understand.",
	"...",
	"Ahaha, it's funny...",
	"You've always been in your own little world...",
	"Your reality...", #AHAHAHAHAHAHA
	"Thinking hard about your passions...",
	"...",
	"I didn't think it would get this bad...",
	"...",
	"Alright, have it your way then.",
	"If you want to be left alone...",
	"I'll leave you be.",
	"...",
	"Just... don't do this to mom, okay?",
	"Please.",
]

static var orangeGirlPeaceDialogue:Array = [
	1.0,
	"Oh?",
	"You...?",
	"Awwww! You want to go to Stubbflasks with my friends tomorrow?",
	"Sure! They love you, you know. They always gush about how inquisitive you are!",
	"...",
	"And... there’s that girl you like~",
	"...",
	"Iris~~~",
	"Oh, the look on your face!",
	"You two look. So. Cute together!",
	"Oh, stop it! I see how you act around her!",
	"Hmmmm...",
	"You know what? I’ll let you in on a little secret...",
	"...",
	"Actually...",
	"No... that’s something for you to figure out tomorrow~",
	"Ahahaha! Oh, stop blushing~!",
	"You look exactly like her when I showed her your poem— [cut]",
	"...",
	"Oops.",
	"Well, shoot, I guess... she knows now~",
	"Ehehehe~!",
	"In my defense, she asked about you~",
	"Can’t wait for tomorr— [cut]",
	"Oh, that’s Mom, she needs help with lunch.",
	"Goodbye, Willow!",
]


## 0 = general
## 1 = timer end
## 2 = defeat
## 3 = peace
static var greenGuyGeneralDialogue:Array[Array] = [
	[
		"hiiiii willow!!!!!",
		"it's sunny outside, i wanna play soccer with you!!",
		"aiden keeps on winning~~~, it’s not fair!!",
		"[prances in]",
		"whaaaa???",
		"[center of screen]",
		"you’re still working???",
		"huhhhhhh??? [fight start]",
		"hehhhhhhhhhh???",
		"bwhaaaaaaaaaaaaaaaaa???",
		"it’s soooooo nice outside though~~~! you must be so cramped!",
		"come on mann—! oh sorry [skip] [hit to button from this, no patience decrease from this though] [hmmmmm i wonder what this means]",
		"come on!!!!!!! aiden has me like, 0 - 20 [increases by 10 each battle, String.format for this]!!!! you’re so good at soccer!!!!",
		"i neeeeeeeeeed youuuuuuuuuuuuuuuuuu!!!!!!!!!",
		"please??????",
		"pleeeeeeeease????????????",
		"pleeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee [cut off here]",
		"BWA—, oh sorry grandma!!!",
		"wait that’s weird she usually doesn’t mind me being loud",
		"ehhhhhhhhhhhh whateverrrrrrr...",
		"...",
		"you’re not budging?????? whyyyyyyyyy",
	],
	
	[
		"bruhhhhhhhhhhhhh",
		"aiden’s yelling for me to come back",
		"ughhhhhhhhhhhhhhhh",
		"ill be back for you, just wait!",
		"team jerry is blasting off agaaaaaaaaaaaaaaaaaaaain",
		"ok bye",
	],
	
	[
		"...",
		"ok fine whatever i’ll just keep losing",
		"ughhhhhhhhhhhhhhhh",
		"i love you but, lordy you can be so robot some times",
		"okay i go now bye",
	],
	
	[
		"oh wait what’s that?",
		"[pause]",
		"ohhhhhhhhh you have a pollen allergy riiiiiiiight",
		"lordy why hasn’t dad gotten- [skip]",
		"oh",
		"um",
		"uh",
		"yeah",
		"well",
		"mom’s getting used to that i guess",
		".",
		"uh",
		".",
		".",
		".",
		"WAIT YOU SAID YOU’D PLAY SOCCER WITH ME TOMORROW???????",
		"YOOOOOOOOOOOOOOOO",
		"THANK YOUUUUUUU",
		"*hug*",
		"oh aiden’s back",
		"...",
		"hehehehehehehehehehehehehehehehehehehehehehehehe",
		"i’m gonna annoy him now bye",
	],
]







	
