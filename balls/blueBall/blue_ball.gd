extends "res://balls/defaultBall/default_ball.gd"

@onready var gravity:float = ProjectSettings.get_setting("physics/2d/default_gravity")

func _ready() -> void:
	super._ready()
	
	randomizeVelocity()

func _physics_process(delta: float) -> void:
	velocity.y += gravity * delta
	
	super._physics_process(delta)

func reflectBall(n:Vector2):
	if velocity.normalized().dot(n) > 0:
		n *= -1.0
	velocity = n.rotated(randf_range(-PI/2.0, PI/2.0)).normalized() * speed
