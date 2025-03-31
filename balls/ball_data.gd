class_name BallData

static var colorToStruct:Dictionary[StringName, BallStruct] = {
	"green" : BallStruct.new(1.0, 5.0),
	"red" : BallStruct.new(5.0, 20.0),
	"blue" : BallStruct.new(2.0, 50.0),
	"gray" : BallStruct.new(10.0, 60.0),
	"orange" : BallStruct.new(20.0, 80.0),
}

static var personToBallColor:Dictionary[StringName, StringName] = {
	"orangeGirl" : "orange",
	"greenGuy" : "green",
	"redGuy" : "red",
	"blueMom" : "blue",
	"grayGrandma" : "gray",
}

static var ballDisplayNameToBallColor:Dictionary[StringName, StringName] = {
	"ORANGE BALL" : "orange",
	"GREEN BALL" : "green",
	"RED BALL" : "red",
	"BLUE BALL" : "blue",
	"GRAY BALL" : "gray",
}

static var useless:Dictionary[StringName, StringName] = {
	"ALEXA" : "orange",
	"JEREMIAH" : "green",
	"AIDEN" : "red",
	"SUSAN" : "blue",
	"LINDA" : "gray",
}

static func colorToStructGet(key:StringName) -> BallStruct:
	return colorToStruct.get(key).duplicate()


class BallStruct:
	var baseDp:float
	var multiplierInfluence:float
	
	@warning_ignore("shadowed_variable")
	func _init(baseDp:float,multiplierInfluence:float) -> void:
		self.baseDp = baseDp
		self.multiplierInfluence = multiplierInfluence
	
	func duplicate() -> BallStruct:
		return BallStruct.new(baseDp, multiplierInfluence)
