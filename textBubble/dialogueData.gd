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
	startUpDictionary(characterToDialogue, [orangeGirlDialogue, greenGuyGeneralDialogue[0], redGuyGeneralDialogue[0], blueMomGeneralDialogue[0], grayGrandmaGeneralDialogue[0] ])
	startUpDictionary(characterToTimerEndDialogue, [orangeGirlTimerEndDialogue, greenGuyGeneralDialogue[1], redGuyGeneralDialogue[1], blueMomGeneralDialogue[1], grayGrandmaGeneralDialogue[1] ])
	startUpDictionary(characterToDefeatDialogue, [orangeGirlDefeatDialogue, greenGuyGeneralDialogue[2], redGuyGeneralDialogue[2], blueMomGeneralDialogue[2], grayGrandmaGeneralDialogue[2] ])
	startUpDictionary(characterToPeaceDialogue, [orangeGirlPeaceDialogue, greenGuyGeneralDialogue[3], redGuyGeneralDialogue[3], blueMomGeneralDialogue[3], grayGrandmaGeneralDialogue[3] ])
	
	convertToUsableArray(grayGrandmaPityDialogue)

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
	"You look exactly like her when I showed her your poem—", # 18
	"...",
	"Oops.",
	"Well, shoot, I guess... she knows now~",
	"Ehehehe~!",
	"In my defense, she asked about you~",
	"Can’t wait for tomorr— ", # 24
	"Oh, that’s Mom, she needs help with dinner.",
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
		"whaaaa???",
		"you’re still working???",
		"huhhhhhh???", #5
		"hehhhhhhhhhh???",
		"bwhaaaaaaaaaaaaaaaaa???",
		"it’s soooooo nice outside though~~~! you must be so cramped!",
		"come on mann—! oh sorry—", #9
		"come on!!!!!!! aiden has me like, 0 - 20!!!! you’re so good at soccer!!!!",
		"i neeeeeeeeeed youuuuuuuuuuuuuuuuuu!!!!!!!!!",
		"please??????",
		"pleeeeeeeease????????????",
		"pleeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee—", #14
		"BWA—, oh sorry grandma linda!!!",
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
		"ohhhhhhhhh you have a pollen allergy riiiiiiiight",
		"lordy why hasn’t dad gotten—", #2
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

static var redGuyGeneralDialogue:Array[Array] = [
	
	[
		1.0,
		"Hi.",
	],
	
	[
		1.0,
		"Bye.",
	],
	
	[
		2.0,
		"You’re just like Dad.",
	],
	
	[
		1.0,
		"Help Mom from now on. Okay?",
	],
	
]

static var blueMomGeneralDialogue:Array[Array] = [
	
	[
		"Willow!",
		"Dinner is ready!",
		"Oh...", #2
		"You’re still... working...",
		"...",
		"Do you... want to have dinner?",
		"I made it myself. Or, well, with Alexa’s help.",
		"I’m not that bad at cooking, am I...?",
		"I hope not. I would’ve had experience if Mich—",
		"OH...",
		"Um... sorry...",
		"I can’t say his name. It hurts.",
		"I’m a bad mother.",
	],
	
	[
		"Wait...",
		"OH NO IT’S BURNING HOLY SHIOHUHIMEANSHOOT I HAVE TO GO",
	],
	
	[
		2.0,
		"...",
		"No, you’re not like him, you’re not like him, you’re not like him",
		"No, you’d stay here, you’d stay here, you’d stay here",
		"No, you’ll be happy, you’ll be happy, you’ll be happy",
		"No, you won’t die, you won’t die, you won’t die",
		"...",
		"I can’t lose you, too.",
		"...",
		"*sob*",
	],
	
	[
		"...",
		"Thank you for saying that.",
		"I know I’m a good mother, it’s just... after what happened...",
		"...",
		"It’s so hard. It’s so hard to see him go.",
		"I... I wanted him to teach me how to cook, but he was so busy all the time.",
		"And yet, he found the time to teach you how to code.",
		"...",
		"Yes, I know, it’s \"programming\", not \"coding\", I get that a lot from him.",
		"Or... got...",
		"...",
		"Michael... why did you agree to fix that powerline?",
		"S-Sorry—  I, just, I was talking to myself.",
		"uuuuuuuuuu... I'm a bad mother...",
		"Ok, fine, I hear you, I'm a good mother, just, ugh.",
		"...",
		"Oh! You'll come down for dinner?",
		"Great! Thank you!",
		"(I never thought she would.)",
		"wait is that smoke",
		"oh",
		"OH",
		"SORRY WILLOW I HAVE TO GO BYE",
	],
	
]

static var grayGrandmaGeneralDialogue:Array[Array] = [
	
	[
		"Must you smith any longer?",
		"Your grades are falling, your mother is struggling,",
		"Your life is falling apart.",
		"And what do you do?",
		"Well, I can't say I'm too surprised. Your father taught you well.", #4
		"It's ironic, you know.",
		"Normally I would be mad, you distancing yourself from your mother, my daughter.",
		"Our family.",
		"But, I liked your father. Admired him, in fact.",
		"He was... how do you young'uns say it?",
		"Based?",
		"...",
		"Based, yes.",
		"Based on what?",
		"Well...",
		"Based on his values, based on his desires, based on his gut, and... few, misconceptions.",
		"Based on his dreams.",
		"Dreams for creative regard, dreams for greatness.",
		"Dreams to support his family, dreams to protect the weak.",
		"That's why he adopted Jerry, you know.",
		"Jeremiah, an only child, had a loving mother and father. Until they were... well...",
		"Let's say... the government didn't want them on... \"country soil\".", #21
		"Bastards.",
		"And Michael wasn't haughty either. Oh no.",
		"Sometimes, I wish he was. Especially after what happened.",
		"To him.",
		"...",
		"He always liked helping people. To a fault.",
		"So, when he got the opportunity to help the town?",
		"Well.",
		"Curiosity has killed the cat?",
		"I would say so.",
		"...",
		"I'm quite morbid, aren't I?",
		"So be it.",
	],
	
	[
		"I will leave you be.",
		"My daughter is... asking me for the fire extinguisher.",
		"Again.",
		"Goodbye, Willow. I will be back.",
	],
	
	[
		2.0,
		"...",
		"May God have mercy on your soul.",
	],
	
	[
		1.0,
		"I'm not morbid? Seriously?",
		"Why, your generation says the wildest things nowadays.",
		"...I like it. It gives character.",
		"...Why, yes, of course. You have character. You think you don't?",
		"Blasphemy. Hershey—heresy. Slip of the tongue.",
		"You may think you're weak, sitting here, arranging art of ones and zeros.",
		"I think you are not. You are strong.",
		"Our family fell, and you stood.",
		"You dedicated yourself to a craft. A little too much, if you will.",
		"Just like your late father.",
		"But now, it's time to stop standing. Sit down. Relax.",
		"Put these great ambitions to rest. For but a moment.",
		"Come. Have dinner with your family.",
	],
	
]

static var grayGrandmaPityDialogue:Array = [
	"Oh, respect your elders, Willow!",
	"Jesus, it's like I'm pulling hair with you!",
	"Yeah, I take the Lord's name in vain, whataboutit?",
	"Oh well.",
	"You've treated at least one of your mates well. Surely, that's good enough.",
	"Now, come downstairs for dinner.",
	"That's an order.",
]

static var AVIUS_LASSUS_THAT_IS_MY_NAME:Array = [
	"AVIUS LASSUS",
	"THAT IS MY NAME",
	"OH TIRED BIRD",
	"WHY MUST YOU SHUN YOUR FAMILY",
	"IS IT HUBRIS, GRIT, OR APATHY",
	"I DECLARE THE VERDICT IN BUT A WORD",
	"GRIEF",
	"YOUR HEART OF RUSTED IRON",
	"A PASSION FIT FOR A LION",
	"DP YOU SAY RIGIDLY",
	"DEP",
	"DEDICATION POINTS I SAY PROMPTLY",
	"AND TODAY I ASK WHAT NOW",
	"AS YOU WHIMPER AND HOWL",
	"I STAND UP AND SAY WITH TRADITION",
	"COLD CALCULATED CONCENTRATION",
	"NOW",
	"REALIZE YOUR MAGNUM OPUS",
	"WORK",
	"WORK",
	"WORK",
	"WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK WORK",

]



	
