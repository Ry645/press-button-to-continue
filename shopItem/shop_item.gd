extends HBoxContainer
class_name ShopItem

var itemData:ShopData.ItemStruct

func withData(data_:ShopData.ItemStruct) -> ShopItem:
	itemData = data_
	return self

func _ready() -> void:
	$vBoxContainer_2/panel/itemNameLabel.text = itemData.displayName
	$vBoxContainer_2/panel/priceLabel.text = str(itemData.baseCost) + " DP"
	
	var scene:PackedScene = load(itemData.displayName)
	$vBoxContainer/panelContainer/itemTransform.add_child(scene.instantiate())
