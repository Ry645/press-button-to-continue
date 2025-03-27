extends Node2D

var screenBounds:Rect2 = Rect2(0, 0, 1920, 1080)

func _ready() -> void:
	GameGlobal.connect("shopSpawnItem", Callable(self, "spawnItem"))

func spawnItem(item):
	if item is Ball:
		var x:float = randf_range(screenBounds.position.x, screenBounds.end.x)
		var y:float = randf_range(screenBounds.position.y, screenBounds.end.y)
		item.global_position = Vector2(x, y)
		get_tree().current_scene.add_child(item)
