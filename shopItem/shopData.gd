class_name ShopData

## contains item structs
static var shopItemData:Dictionary[StringName, ItemStruct] = {
	"greenBall" : ItemStruct.new("GREEN BALL", 10.0, "res://shopItemSprites/greenBallSprite.tscn", "res://balls/greenBall/green_ball.tscn"),
	"redBall" : ItemStruct.new("RED BALL", 20.0, "res://shopItemSprites/redBallSprite.tscn", "res://balls/redBall/red_ball.tscn"),
	"blueBall" : ItemStruct.new("BLUE BALL", 50.0, "res://shopItemSprites/blueBallSprite.tscn", "res://balls/blueBall/blue_ball.tscn"),
	"grayBall" : ItemStruct.new("GRAY BALL", 50.0, "res://shopItemSprites/grayBallSprite.tscn", "res://balls/grayBall/gray_ball.tscn"),
	"orangeBall" : ItemStruct.new("ORANGE BALL", 50.0, "res://shopItemSprites/orangeBallSprite.tscn", "res://balls/orangeBall/orange_ball.tscn"),
	"orangeGirl" : ItemStruct.new("ALEXA", 150.0, "res://shopItemSprites/z_orangeGirl.tscn", "res://bosses/1_defaultBoss/default_boss.tscn"),
	"greenGuy" : ItemStruct.new("JEREMIAH", 160.0, "res://shopItemSprites/z_greenGuy.tscn", "res://bosses/greenGuy/green_guy.tscn"),
	"redGuy" : ItemStruct.new("AIDEN", 170.0, "res://shopItemSprites/z_redGuy.tscn", "res://bosses/redGuy/red_guy.tscn"),
	"blueMom" : ItemStruct.new("SUSAN", 180.0, "res://shopItemSprites/z_blueMom.tscn", "res://bosses/blueMom/blue_mom.tscn"),
	"grayGrandma" : ItemStruct.new("LINDA", 200.0, "res://shopItemSprites/z_grayGrandma.tscn", "res://bosses/grayGrandma/gray_grandma.tscn"),
	
}

# each array should have the same length as shopItemData.keys().size()
static var itemWeights:Dictionary[int, Array] = {
	0 : [4, 0, 0, 0, 0],
	1 : [3, 1, 0, 0, 0],
	5 : [2, 1, 1, 0, 0],
	10 : [1, 1, 1, 1, 0],
	20 : [1, 1, 1, 1, 1],
	#start of bosses after 20
}

static func getPriceModifier(itemsBought:int):
	return maxi(4 * itemsBought ** 2, 1)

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
	print(boughtItems.size())
	var keys:Array[StringName] = shopItemData.keys()
	
	var weightArr:Array
	for key in itemWeights.keys():
		if boughtItems.size() >= key:
			weightArr = itemWeights.get(key).duplicate()
			if key == 20:
				for name in BossData.bossToBallVolleyPath.keys():
					if name in GameGlobal.bossesEncountered:
						weightArr.append(0)
					else:
						weightArr.append(1)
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
