extends Node

#WARNING load() functions may cause unnecessary performance issues

@export var debugMode:bool = false

@onready var game_timer:TimerGame = $gameTimer

var levelSelect:String = "res://titleScreen/levelSelect/levelSelect.tscn"
var levels:Array[String] = [
	"res://levels/level_1.tscn",
]
var titleScreen:String = "res://titleScreen/titleScreen.tscn"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pauseExecution") && debugMode:
		breakpoint

func loadScene(scene:String):
	get_tree().change_scene_to_packed(load(scene))

func loadLevel(index:int):
	loadScene(levels[index])

func loadLevelSelect():
	loadScene(levelSelect)

func loadTitleScreen():
	loadScene(titleScreen)

func exitGame():
	get_tree().quit()

## anything with this group needs to have
## 1: a spacePriority var
## 2: a spaceAction func
func spacePressed():
	var resultNode = getMostImportantSpaceActionNode()
	
	if resultNode && resultNode.has_method("spacePressed"):
		resultNode.spacePressed()
	else:
		print("space press fail")

func spaceReleased():
	var resultNode = getMostImportantSpaceActionNode()
	
	if resultNode && resultNode.has_method("spaceReleased"):
		resultNode.spaceReleased()
	else:
		print("space release fail")

func getMostImportantSpaceActionNode() -> Node:
	var resultNode:Node
	for node:Node in get_tree().get_nodes_in_group("hasSpaceAction"):
		if !resultNode || resultNode.spacePriority < node.spacePriority:
			resultNode = node
	return resultNode

func alterDP(amount:float):
	get_tree().get_nodes_in_group("dpLabel")[0].alterDP(amount)
