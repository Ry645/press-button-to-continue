extends Node2D
class_name BallRing

@onready var animated_sprite_2d: AnimatedSprite2D = %mainRing

func _ready() -> void:
	animated_sprite_2d.animation = "default"

func playAnimation(index:int):
	var theAnim:String = ""
	match index:
		0:
			theAnim = "default"
		1:
			theAnim = "active"
	
	animated_sprite_2d.animation = theAnim

func activateEffect():
	$effect.play()
