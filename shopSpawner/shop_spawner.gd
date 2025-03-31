extends Node2D

var screenBounds:Rect2 = Rect2(0, 0, 1920, 1080)

func _ready() -> void:
	GameGlobal.connect("shopSpawnItem", Callable(self, "spawnItem"))
	
	GameGlobal.heIsComing.connect(Callable(self, "whenHeIsComing"))

func spawnItem(item):
	if item is Ball:
		var x:float = randf_range(screenBounds.position.x, screenBounds.end.x)
		var y:float = randf_range(screenBounds.position.y, screenBounds.end.y)
		item.global_position = Vector2(x, y)
		if item.friendly:
			# acitvate x
			for bossStr in GameGlobal.bossesDefeated:
				if BallData.personToBallColor.get(bossStr) == item.ballColor:
					item.activateX()
					break
			
			get_tree().get_nodes_in_group("ballHandler")[0].add_child(item)
		else:
			item.activateX()
			get_tree().current_scene.add_child(item)
	
	if item is Boss:
		var thePos:Vector2 = get_tree().get_nodes_in_group("bossPosition")[0].global_position
		item.global_position = thePos
		get_tree().current_scene.add_child(item)
	
	if item is BallVolley:
		get_tree().current_scene.add_child(item)

func whenHeIsComing(yes:bool):
	if !yes:
		return
	
	var thePos:Vector2 = get_tree().get_nodes_in_group("bossPosition")[0].global_position
	var item = load("res://AVIUS_LASSUS/AVIUS_LASSUS.tscn").instantiate()
	get_tree().current_scene.add_child(item)
