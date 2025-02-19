## attached to an object that should be interacted with
## most methods can be overriden to do something else or defined by parent

extends Area2D
class_name InteractableArea

#TEST test all of this

## if the parent doesn't have a shader material, give it an outline shader on runtime
## make all of its children use parent material as well
func _ready() -> void:
	var parent:Node = get_parent()
	if parent is CanvasItem && parent.material == null:
		parent.material = load("res://shaders/outline/outlineShader.tres").duplicate()
		
		setPropertyForChildren(get_parent(), "use_parent_material", true)
	
	#_testMethods() #don't uncomment this unless troubleshooting

## can be overriden to do something else or defined by parent
## otherwise shows and hides a default outline
func hover(args:Array = []):
	var parent:Node = get_parent()
	# use parent method if present
	if parent.has_method("hover"):
		parent.hover()
		return
	
	# default method
	if canHover(args):
		showOutline()
		await get_tree().physics_frame
		hideOutline()

## can be overriden to do something else or defined by parent
## otherwise throws an error
func interact(args:Array = []):
	if !get_parent().has_method("interact"):
		# to catch mistakes
		breakpoint
		printerr("interact method not defined in", get_parent())
		return
	
	# default method
	if canInteract(args):
		get_parent().interact()

## if not defined, defaults to true
func canHover(args:Array = []) -> bool:
	if get_parent().has_method("canHover"):
		return get_parent().canHover()
	
	return true

## if not defined, defaults to true
func canInteract(args:Array = []) -> bool:
	if get_parent().has_method("canInteract"):
		return get_parent().canInteract()
	
	return true

func showOutline():
	if get_parent().has_method("showOutline"):
		get_parent().showOutline()
		return
	
	get_parent().material.set_shader_parameter("process", true)

func hideOutline():
	if get_parent().has_method("hideOutline"):
		get_parent().hideOutline()
		return
	
	get_parent().material.set_shader_parameter("process", false)

#TEST
func setPropertyForChildren(parent:Node, property:String, value, deep:bool = true):
	for child in parent.get_children():
		if deep:
			setPropertyForChildren(child, property, value, deep)
		
		if property in child:
			child.set(property, value)
			print(self, ": property" + property + "not in", child)


func _testMethods():
	hover()
	canHover()
	interact()
	canInteract()
	showOutline()
	hideOutline()
