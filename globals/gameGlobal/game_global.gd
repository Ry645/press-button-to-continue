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
	var resultNode
	for node in get_tree().get_nodes_in_group("hasSpaceAction"):
		if !resultNode || resultNode.spacePriority < node.spacePriority:
			resultNode = node
	
	if resultNode:
		resultNode.spaceAction()
	else:
		print("no node with spaceAction")
