extends Control
class_name ShopNode

var spacePriority = 0
var shopOpen:bool = false

@onready var queue: ShopQueue = $panel/queue

var endItAll:bool = true
var endGame:bool = false

#func _process(delta: float) -> void:
	#if GameGlobal.debugMode && Input.is_action_just_pressed("space"):
		#open()
	#if GameGlobal.debugMode && Input.is_action_just_pressed("ui_text_backspace"):
		#close()

func _ready() -> void:
	position = Vector2(0.0, 0.0)
	$panel.position = Vector2(1920.0, 32.0)
	spacePriority = 0
	
	# emitted in the button
	GameGlobal.connect("shopOpened", Callable(self, "open"))
	GameGlobal.connect("shopClosed", Callable(self, "close"))
	
	GameGlobal.setCombatEnabled.connect(Callable(self, "onSetCombatEnabled"))
	GameGlobal.heIsComing.connect(Callable(self, "heCame"))
	
	visible = true
	
	$panel/restockPos/panel/control/chargeReqSprite.setCharge(5)

func open():
	$lerpPositionOverTimeNode.setPositions(false)
	spacePriority = 1
	shopOpen = true

func close():
	$lerpPositionOverTimeNode.setPositions(true)
	spacePriority = 0
	shopOpen = false

func onSetCombatEnabled(combat:bool):
	if combat:
		GameGlobal.shopClosed.emit()
	else:
		setEnabled(true)

func setEnabled(enabled:bool):
	Util.setEnabled(self, enabled)

func _on_move_timer_timeout() -> void:
	if GameGlobal.combatEnabled:
		setEnabled(false)
	
	if !shopOpen:
		$ballUnlockedNode.visible = false

func heCame(yes:bool):
	endGame = true
	$panel/queue/label.text = "IDEAS"
	$panel/restockPos/panel_2/label.text = "END IT ALL" if endItAll else "EXIT"
