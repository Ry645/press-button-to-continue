extends Node
class_name DialogueData

class SpeechStruct:
	var text:String
	var willContinueText:bool
	var continueWaitTime:float
	
	@warning_ignore("shadowed_variable")
	func _init(text:String, willContinueText:bool = false, continueWaitTime:float = 0.75) -> void:
		self.text = text
		self.willContinueText = willContinueText
		self.continueWaitTime = continueWaitTime
	
	func duplicate():
		return SpeechStruct.new(text, willContinueText, continueWaitTime)
