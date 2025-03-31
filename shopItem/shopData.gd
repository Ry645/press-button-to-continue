class_name ShopData

## contains item structs
static var shopItemData:Dictionary[StringName, ItemStruct] = {
	"greenBall" : ItemStruct.new("GREEN BALL", 10.0, "res://shopItemSprites/greenBallSprite.tscn", "res://balls/greenBall/green_ball.tscn"),
	"redBall" : ItemStruct.new("RED BALL", 20.0, "res://shopItemSprites/redBallSprite.tscn", "res://balls/redBall/red_ball.tscn"),
	"blueBall" : ItemStruct.new("BLUE BALL", 50.0, "res://shopItemSprites/blueBallSprite.tscn", "res://balls/blueBall/blue_ball.tscn"),
	"grayBall" : ItemStruct.new("GRAY BALL", 100.0, "res://shopItemSprites/grayBallSprite.tscn", "res://balls/grayBall/gray_ball.tscn"),
	"orangeBall" : ItemStruct.new("ORANGE BALL", 200.0, "res://shopItemSprites/orangeBallSprite.tscn", "res://balls/orangeBall/orange_ball.tscn"),
	"orangeGirl" : ItemStruct.new("ALEXA", 1000.0, "res://shopItemSprites/z_orangeGirl.tscn", "res://bosses/1_defaultBoss/default_boss.tscn"),
	"greenGuy" : ItemStruct.new("JEREMIAH", 2000.0, "res://shopItemSprites/z_greenGuy.tscn", "res://bosses/greenGuy/green_guy.tscn"),
	"redGuy" : ItemStruct.new("AIDEN", 3000.0, "res://shopItemSprites/z_redGuy.tscn", "res://bosses/redGuy/red_guy.tscn"),
	"blueMom" : ItemStruct.new("SUSAN", 4000.0, "res://shopItemSprites/z_blueMom.tscn", "res://bosses/blueMom/blue_mom.tscn"),
	"grayGrandma" : ItemStruct.new("LINDA", 5000.0, "res://shopItemSprites/z_grayGrandma.tscn", "res://bosses/grayGrandma/gray_grandma.tscn"),
	
}

# each array should have the same length as shopItemData.keys().size()
static var itemWeights:Dictionary[int, PackedFloat32Array] = {
	0 : PackedFloat32Array([3, 1, 0, 0, 0])
}

#INFO meant as documentation
#var allItemKeys:Array[StringName] = [
	#"greenBall",
	#"redBall",
	#"blueBall",
	#"grayBall",
	#"orangeBall",
#]

static func shopItemDataGet(key:StringName) -> ItemStruct:
	return shopItemData.get(key).duplicate()

static func getAllItemKeys():
	return shopItemData.keys()

static func getRandomItemStruct(boughtItems:Array[ShopData.ItemStruct]) -> ShopData.ItemStruct:
	var keys:Array[StringName] = shopItemData.keys()
	
	var weightArr:PackedFloat32Array
	for key in itemWeights.keys():
		if boughtItems.size() >= key:
			weightArr = itemWeights.get(key)
			break
	
	var chosenIndex:int = GameGlobal.rng.rand_weighted(weightArr)
	var shopItemDataKey:StringName = getAllItemKeys()[chosenIndex]
	
	return shopItemDataGet(shopItemDataKey)

class ItemStruct:
	var displayName:String
	var baseCost:float
	var spritePath:StringName
	var itemScenePath:StringName
	
	@warning_ignore("shadowed_variable")
	func _init(displayName:String, baseCost:float, spritePath:StringName, itemScenePath:StringName) -> void:
		self.displayName = displayName
		self.baseCost = baseCost
		self.spritePath = spritePath
		self.itemScenePath = itemScenePath
	
	func duplicate() -> ItemStruct:
		return ItemStruct.new(displayName, baseCost, spritePath, itemScenePath)
