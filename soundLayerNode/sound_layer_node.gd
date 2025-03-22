extends Node
class_name SoundLayerNode

@export var soundDelays:Array[float]

func playSounds():
	var children = get_children()
	for i in range(children.size()):
		var child = children[i]
		if child is AudioStreamPlayer:
			child.play()
			await get_tree().create_timer(soundDelays[i])
