extends Area2D
class_name InteractingArea

#TEST test all of this

var storedArea:InteractableArea

func tryHover():
	# override
	if get_parent().has_method("tryHover"):
		get_parent().tryHover()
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


func tryInteract():
	if get_parent().has_method("tryInteract"):
		get_parent().tryInteract()
		return
	
	if storedArea:
		storedArea.interact([])
