extends Node2D
class_name BallRing

@onready var animated_sprite_2d: AnimatedSprite2D = %mainRing

@export var storedBallAreas:Array[InteractableArea] = []

func _ready() -> void:
	animated_sprite_2d.animation = "default"

func playAnimation(index:int):
	var theAnim:String = ""
	match index:
		0:
			theAnim = "default"
		1:
			theAnim = "active"
	
	animated_sprite_2d.play(theAnim)

func activateEffect():
	$effect.play()

#CONTINUE
func tryHover(args:Array = []):
	var allBallAreas:Array[InteractableArea] = []
	for area:Area2D in $interactingArea.get_overlapping_areas():
		if area is InteractableArea && area.canHover(args):
			allBallAreas.append(area)
	
	if allBallAreas.size() == 0 && %mainRing.animation != "default":
		playAnimation(0)
	elif allBallAreas.size() != 0 && %mainRing.animation != "active":
		playAnimation(1)
	
	storedBallAreas = allBallAreas

func tryInteract(args:Array = [], skipMethodCheck:bool = false):
	for area in storedBallAreas:
		area.interact(args)
