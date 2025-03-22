extends Node2D

@export var bookNode:BookNode
@export var defaultWaitTime = 2.0
## page -> time wait
@export var pagesToWaitOn:Dictionary[int, float] = {
	0: 10.0, # waitStart
	1: 5.0, # gameTitle
	2: 5.0, # waitForDp
	3: 5.0, # show dp
	4: 4.0, # dpExplain
	5: 4.0, # waitBlip
	6: 0.01, #jajaFunnyBlip
	7: 3.0, # waitExplainBlip
	8: 5.0, # explainBlip
	11: 5.0, # wait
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
