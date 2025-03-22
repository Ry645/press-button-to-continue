extends Node

func getSoundLayerNode(index:int) -> SoundLayerNode:
	var i = 0
	for child in get_children():
		if child is SoundLayerNode:
			if i >= index:
				return child
			i+=1
	
	assert(false, "tried to get out of bounds sound layer node")
	return null

func getAudioPlayer(index:int) -> AudioStreamPlayer:
	var i = 0
	for child in get_children():
		if child is AudioStreamPlayer:
			if i >= index:
				return child
			i+=1
	
	assert(false, "tried to get out of bounds audio")
	return null
