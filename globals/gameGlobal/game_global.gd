extends Node

#WARNING load() functions may cause unnecessary performance issues

@export var debugMode:bool = false

@onready var game_timer:TimerGame = $gameTimer
var shopNodeRef:ShopNode
var dpLabelRef:DpLabel
var buttonRef:TheButton
var combatEnabled:bool = false
var bossesDefeated:Array[StringName]
var bossesEncountered:Array[StringName]

var rng = RandomNumberGenerator.new()

var levels:Array[String] = [
	"res://levels/0_tutorial.tscn",
	"res://levels/1_main_level.tscn",
	"res://levels/2_green_guy_fight.tscn"
]
var titleScreen:String = "res://titleScreen/titleScreen.tscn"

signal shopOpened
signal shopClosed

signal buttonBuyItem(buttonCharge:int)
signal shopDeclinePurchase()
signal shopSpawnItem(item)

signal ballCaught(ball:Ball)
signal ballLeftRing(ball:Ball)

signal setCombatEnabled(enabled:bool)
signal alterPatience(amount:float)

signal setPeaceMode(mode:bool)
## 0 = try again, 1 = bad, 2 = good
signal fightEnd(state:int)

signal heIsComing(yes:bool)

func _ready() -> void:
	initClasses()
	
	#if !debugMode:
		#Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	shopNodeRef = get_tree().get_nodes_in_group("shop")[0]
	dpLabelRef = get_tree().get_nodes_in_group("dpLabel")[0]
	buttonRef = get_tree().get_nodes_in_group("theButton")[0]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pauseExecution"):
		breakpoint
	if Input.is_action_just_pressed("ui_text_backspace") && debugMode:
		print(get_tree().get_nodes_in_group("hasSpaceAction"))
	#if Input.is_action_just_pressed("toggleDebugMode") && Engine.is_embedded_in_editor(): #WARNING could leak debug mode to player
		#debugMode = !debugMode

func initClasses():
	DialogueData.startUp()

func loadScene(scene:String):
	get_tree().change_scene_to_packed(load(scene))

func loadLevel(index:int):
	loadScene(levels[index])

func loadTitleScreen():
	loadScene(titleScreen)

func exitGame():
	get_tree().quit()

## anything with this group needs to have a spacePriority var
## should also have spacePressed and spaceReleased
## nodes with the same priority are interacted with at the same time
func spacePressed():
	var resultNodes = getPrioritySpaceActionNodes()
	
	if resultNodes.size() > 0:
		for resultNode in resultNodes:
			if resultNode.has_method("spacePressed"):
				resultNode.spacePressed()
	else:
		print("space press fail")

func spaceReleased():
	var resultNodes = getPrioritySpaceActionNodes()
	
	if resultNodes.size() > 0:
		for resultNode in resultNodes:
			if resultNode.has_method("spaceReleased"):
				resultNode.spaceReleased()
	else:
		print("space press fail")

func getPrioritySpaceActionNodes() -> Array[Node]:
	var resultNodes:Array[Node]
	var highestPriority:int
	for node:Node in get_tree().get_nodes_in_group("hasSpaceAction"):
		# if start, start
		if resultNodes.size() == 0:
			resultNodes.append(node)
			highestPriority = node.spacePriority
		# if same priority, combo nodes
		elif node.spacePriority == highestPriority:
			resultNodes.append(node)
		# if greater priority, kick out nodes, then add
		elif node.spacePriority > highestPriority:
			resultNodes.clear()
			resultNodes.append(node)
			highestPriority = node.spacePriority
	return resultNodes

func canBeInteractedWith(node:Node) -> bool:
	for resultNode in getPrioritySpaceActionNodes():
		if resultNode == node:
			return true
	return false

func alterDP(amount:float):
	dpLabelRef.alterDP(amount)


func _on_set_combat_enabled(enabled:bool) -> void:
	combatEnabled = enabled

## 1 = timer, 2 = bad, 3 = good
func _on_fight_end(state: int) -> void:
	var boss:Boss = get_tree().get_nodes_in_group("boss")[0]
	# adds boss if defeated
	if state == 2:
		bossesDefeated.append(boss.dialogueCharacter)
		bossesEncountered.append(boss.dialogueCharacter)
		for ball:Ball in get_tree().get_nodes_in_group("ball"):
			if BallData.personToBallColor.get(boss.dialogueCharacter) == ball.ballColor:
				ball.activateX()
	
	if state == 3:
		bossesEncountered.append(boss.dialogueCharacter)
