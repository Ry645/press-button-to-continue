extends "res://balls/defaultBall/default_ball.gd"

@onready var gravity:float = ProjectSettings.get_setting("physics/2d/default_gravity")
@export var pointOfGravity:Vector2 = Vector2(960.0, 270.0)

func _ready() -> void:
	super._ready()
	
	randomizeVelocity()

func _physics_process(delta: float) -> void:
	var directionToPoint:Vector2 = (pointOfGravity - global_position).normalized()
	velocity += directionToPoint * gravity * delta
	
	super._physics_process(delta)
