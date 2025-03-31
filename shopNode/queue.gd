extends Control
class_name ShopQueue

@onready var item_holder: VBoxContainer = %itemHolder
@export var shopSize:int = 4

var shopItemScene:PackedScene
var shopItemPath:String = "res://shopItem/shop_item.tscn"

#SAVE bought items should save and spawn in on game reopen
var boughtItems:Array[ShopData.ItemStruct]

# for debug only
var debugTestItems:Array[StringName] = [
	"orangeGirl", "greenGuy", "redGuy", "blueMom", "grayGrandma", "orangeBall"
]
var debugTestItemsIndex:int = 0

# amount of items bought directly coorelates with random weights of balls that can show up in shop
# use dictionary for this by storing weights with num bought items

func _ready() -> void:
	loadAll()
	restockShop()
	GameGlobal.connect("buttonBuyItem", Callable(self, "buyItem"))

func loadAll():
	shopItemScene = load(shopItemPath)

func getRandomItemData() -> ShopData.ItemStruct:
	return ShopData.getRandomItemStruct(boughtItems)

func addItem():
	var data:ShopData.ItemStruct = getRandomItemData()
	# custom to test items
	if GameGlobal.debugMode:
		data = ShopData.shopItemDataGet(debugTestItems[debugTestItemsIndex])
		debugTestItemsIndex = (debugTestItemsIndex + 1) % debugTestItems.size()
	
	var item = shopItemScene.instantiate().withData(data)
	#HACK WARNING why
	#if item is Boss:
		#GameGlobal.bossesEncountered.append(item.dialogueCharacter)
	item_holder.add_child(item) # need item data with weights

func updateChargeOrder():
	for i in range(item_holder.get_children().size()):
		item_holder.get_child(i).setChargeAmount(i)

func buyItem(charge:int):
	if charge in range(1, 5):
		var child = item_holder.get_child(charge - 1)
		
		# if not enough money
		if child.itemData.baseCost > GameGlobal.dpLabelRef.statNodeRef.currentVal:
			GameGlobal.shopDeclinePurchase.emit()
			SoundFX.playAudioPlayer(6)
			return
		
		# decrease money
		GameGlobal.dpLabelRef.statNodeRef.alter(-child.itemData.baseCost)
		
		var scene:PackedScene = load(child.itemData.itemScenePath)
		GameGlobal.shopSpawnItem.emit(scene.instantiate())
		
		boughtItems.append(child.itemData)
		# die
		child.queue_free()
		# weak
		item_holder.remove_child(child)
		
		# prepare thyself
		addItem()
		
		# forgive me my children
		updateChargeOrder()
		
		# waaaaaaaaaaaaaaaaaaaaaaa
		SoundFX.playLayerSoundNode(4)
	
	if charge == 5:
		if get_parent().get_parent().endGame && !GameGlobal.debugMode:
			get_tree().change_scene_to_file("res://endings/bad_ending.tscn")
		
		restockShop()
		SoundFX.playAudioPlayer(12)

func restockShop():
	#clear children to fill in with own
	for child in item_holder.get_children():
		child.queue_free()
		#HACK
		#if child.itemData:
			#var color = BallData.useless.get(child.itemData.displayName)
			#GameGlobal.bossesEncountered.erase(BallData.personToBallColor.find_key(color))
		# prevent charge order bug
		item_holder.remove_child(child)
	#yahoo
	for i in range(shopSize):
		addItem()
	
	updateChargeOrder()
