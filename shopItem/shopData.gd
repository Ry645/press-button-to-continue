class_name ShopData

## contains item structs
static var shopItemData:Dictionary[StringName, ItemStruct] = {
	"greenBall" : ItemStruct.new("GREEN BALL", 10.0, "res://shopItemSprites/greenBallSprite.tscn"),
	"redBall" : ItemStruct.new("RED BALL", 20.0, "res://shopItemSprites/redBallSprite.tscn"),
	"blueBall" : ItemStruct.new("BLUE BALL", 50.0, "res://shopItemSprites/blueBallSprite.tscn"),
	"grayBall" : ItemStruct.new("GRAY BALL", 100.0, "res://shopItemSprites/grayBallSprite.tscn"),
	"orangeBall" : ItemStruct.new("ORANGE BALL", 200.0, "res://shopItemSprites/orangeBallSprite.tscn"),
}

class ItemStruct:
	var displayName:String
	var baseCost:float
	var spritePath:StringName
	
	func _init(displayName:String, baseCost:float, spritePath:StringName) -> void:
		self.displayName = displayName
		self.baseCost = baseCost
		self.spritePath = spritePath
