extends Area2D
class_name InteractingArea

## the user this area will affect.
## if null, defaults to parent.
@export var user:Node2D

#TEST test all of this

var storedArea:InteractableArea

func _ready() -> void:
	# if only user is null, then default to owner
	# if both user and owner is null, then default to parent
	if user == null:
		user = owner
		if owner == null:
			user = get_parent()

func _physics_process(delta: float) -> void:
	tryHover()

func tryHover():
	# override
	if user.has_method("tryHover"):
		user.tryHover()
		return
	
	
	# default logic
	# closest interactable object gets the hover outline
	var closestArea:InteractableArea
	for area:Area2D in get_overlapping_areas():
		if area is InteractableArea && area.canHover([]): # empty args
			if !closestArea:
				closestArea = area
			if area.global_position.distance_to(global_position) < closestArea.global_position.distance_to(global_position):
				closestArea = area
	if closestArea:
		closestArea.hover()
		storedArea = closestArea
	else:
		storedArea = null


func tryInteract():
	if user.has_method("tryInteract"):
		user.tryInteract()
		return
	
	if storedArea != null:
		storedArea.interact([])
