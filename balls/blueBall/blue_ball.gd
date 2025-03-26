extends "res://balls/defaultBall/default_ball.gd"

@onready var gravity:float = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready() -> void:
	randomizeVelocity()

func _physics_process(delta: float) -> void:
	velocity.y -= gravity
	
	super._physics_process(delta)
