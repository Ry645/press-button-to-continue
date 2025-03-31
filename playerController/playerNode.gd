extends Node2D

func _ready() -> void:
	GameGlobal.heIsComing.connect(Callable(self, "whenHeIsComing"))

func _physics_process(delta: float) -> void:
	inputProcess(delta)

func inputProcess(delta: float):
	if Input.is_action_just_pressed("space"):
		GameGlobal.spacePressed()
	if Input.is_action_just_released("space"):
		GameGlobal.spaceReleased()
	
	if GameGlobal.debugMode && Input.is_action_just_pressed("ui_left"):
		GameGlobal.heIsComing.emit(true)

func whenHeIsComing(yes:bool):
	Util.setEnabled(self, !yes)
