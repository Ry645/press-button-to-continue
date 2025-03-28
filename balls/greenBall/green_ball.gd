#TODO change random direction when interacted with

extends "res://balls/defaultBall/default_ball.gd"


@export var centerPoint:Vector2 = Vector2(960.0, 270.0)


func _ready() -> void:
	super._ready()
	
	startBallToCenterPoint(self, centerPoint)

func reflectBall(n:Vector2):
	velocity = -velocity
