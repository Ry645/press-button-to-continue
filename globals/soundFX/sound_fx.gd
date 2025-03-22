extends Node

func getLayerSoundNode(index:int) -> LayerSoundNode:
	var i = 0
	for child in get_children():
		if child is LayerSoundNode:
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

func playLayerSoundNode(index:int):
	getLayerSoundNode(index).playSounds()

func playAudioPlayer(index:int):
	getAudioPlayer(index).play()
