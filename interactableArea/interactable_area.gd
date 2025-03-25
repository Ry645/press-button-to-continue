## attached to an object that should be interacted with
## most methods can be overriden to do something else or defined by user

## define these methods in parent:
## hover, interact, canHover, canInteract, showOutline, hideOutline

extends Area2D
class_name InteractableArea

## the user this area will affect.
## if null, defaults to parent.
@export var user:Node2D

## if true, the user is force auto assigned to be the parent instead of the owner
## useful for adding into a level
@export var userIsParent:bool = false

#TEST test all of this

## if the user doesn't have a shader material, give it an outline shader on runtime
## make all of its children use user material as well
func _ready() -> void:
	# if only user is null, then default to owner
	# if both user and owner is null, then default to parent
	if user == null:
		user = owner
		if owner == null || userIsParent:
			user = get_parent()
	
	
	# setting default material
	if user.material == null:
		user.material = load("res://shaders/outline/outlineShader.tres").duplicate()
		
		setPropertyForChildren(user, "use_parent_material", true)
	
	#_testMethods() #don't uncomment this unless troubleshooting

## can be overriden to do something else or defined by user
## otherwise shows and hides a default outline
func hover(args:Array = []):
	# use user method if present
	if user.has_method("hover"):
		user.hover(args)
		return
	
	# default method
	if canHover(args):
		showOutline()
		await get_tree().physics_frame
		hideOutline()

## can be overriden to do something else or defined by user
## otherwise throws an error
func interact(args:Array = []):
	if !user.has_method("interact"):
		# to catch mistakes
		breakpoint
		printerr("interact method not defined in", user)
		return
	
	# default method
	if canInteract(args):
		user.interact(args)

## if not defined, defaults to true
func canHover(args:Array = []) -> bool:
	if user.has_method("canHover"):
		return user.canHover(args)
	
	return true

## if not defined, defaults to true
func canInteract(args:Array = []) -> bool:
	if user.has_method("canInteract"):
		return user.canInteract(args)
	
	return true

func showOutline():
	if user.has_method("showOutline"):
		user.showOutline()
		return
	
	user.material.set_shader_parameter("process", true)

func hideOutline():
	if user.has_method("hideOutline"):
		user.hideOutline()
		return
	
	user.material.set_shader_parameter("process", false)

#TEST
func setPropertyForChildren(parent:Node, property:String, value, deep:bool = true):
	for child in parent.get_children():
		if deep:
			setPropertyForChildren(child, property, value, deep)
		
		if property in child:
			child.set(property, value)


func _testMethods():
	hover()
	canHover()
	interact()
	canInteract()
	showOutline()
	hideOutline()
	setPropertyForChildren(self, "modulate", Color(0,0,0))
