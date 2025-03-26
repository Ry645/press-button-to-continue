#TODO change random direction when interacted with

extends "res://balls/defaultBall/default_ball.gd"

func reflectBall(n:Vector2):
	velocity = -velocity
