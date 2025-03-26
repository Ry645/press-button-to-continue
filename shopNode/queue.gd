extends Control
class_name ShopQueue

@onready var item_holder: VBoxContainer = %itemHolder
@export var shopSize:int = 4

var shopItemScene:PackedScene
var shopItemPath:String = "res://shopItem/shop_item.tscn"

#SAVE bought items should save
var boughtItems:Array[ShopData.ItemStruct]

# amount of items bought directly coorelates with random weights of balls that can show up in shop
# use dictionary for this by storing weights with num bought items

func _ready() -> void:
	loadAll()
	
	#clear children to fill in with own
	for child in item_holder.get_children():
		child.queue_free()
		# prevent charge order bug
		item_holder.remove_child(child)
	#yahoo
	for i in range(shopSize):
		addItem()
	
	updateChargeOrder()

func loadAll():
	shopItemScene = load(shopItemPath)

func getRandomItemData() -> ShopData.ItemStruct:
	return ShopData.getRandomItemStruct(boughtItems)

func addItem():
	item_holder.add_child(shopItemScene.instantiate().withData(getRandomItemData())) # need item data with weights

func updateChargeOrder():
	for i in range(item_holder.get_children().size()):
		item_holder.get_child(i).setChargeAmount(i)
