extends HBoxContainer
class_name ShopItem

var itemData:ShopData.ItemStruct
var chargeAmount:int

func withData(data_:ShopData.ItemStruct) -> ShopItem:
	itemData = data_
	return self

func _ready() -> void:
	if itemData == null:
		return
	var textToAdd = ""
	for bossDefeated in GameGlobal.bossesDefeated:
		if BallData.personToBallColor.get(bossDefeated) == BallData.ballDisplayNameToBallColor.get(itemData.displayName):
			textToAdd += " X"
			break
	
	#TODO prevent duped bosses
	var color = BallData.useless.get(itemData.displayName)
	for name in GameGlobal.bossesEncountered:
		if color == BallData.personToBallColor.get(name):
			itemData = ShopData.shopItemDataGet("greenBall")
	
	$vBoxContainer_2/panel/itemNameLabel.text = itemData.displayName + textToAdd
	editPrice()
	$vBoxContainer_2/panel/priceLabel.text = str(int(itemData.baseCost)) + " DP"
	
	var scene:PackedScene = load(itemData.spritePath)
	var sprite = scene.instantiate()
	$vBoxContainer/panelContainer/itemTransform.add_child(sprite)
	
	if textToAdd != "":
		sprite.add_child(load("res://shopItemSprites/x.tscn").instantiate())
	

func setChargeAmount(orderInLine:int):
	chargeAmount = orderInLine + 1
	
	$vBoxContainer/panelContainer_2/chargeReqPos/chargeReqSprite.setCharge(chargeAmount)

func editPrice():
	itemData = itemData.duplicate()
	if GameGlobal.shopNodeRef.queue:
		itemData.baseCost *= ShopData.getPriceModifier(GameGlobal.shopNodeRef.queue.boughtItems.size())
		itemData.baseCost /= 2
