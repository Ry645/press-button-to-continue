extends Node2D

@export var bookNode:BookNode
@export var defaultWaitTime = 2.0
## page -> time wait
@export var pagesToWaitOn:Dictionary[int, float] = {
	0: 10.0,
	1: 3.0, # metal hitting sound like ds3 subnautica sound
	2: 10.0,
	3: 5.0, # show
}

func _ready() -> void:
	if !bookNode:
		bookNode = get_tree().get_nodes_in_group("bookNode")[0]
	
	$bookNodePageDelay.start(pagesToWaitOn.get(0, defaultWaitTime))

func advance():
	if $bookNodePageDelay.is_stopped() || GameGlobal.debugMode:
		bookNode.nextPage()
		specialEffects()
		$bookNodePageDelay.start(pagesToWaitOn.get(bookNode.currentPage, defaultWaitTime))

## woooo sounds
func specialEffects():
	if bookNode.currentPage == 1:
		SoundFX.getLayerSoundNode(2).playSounds()
