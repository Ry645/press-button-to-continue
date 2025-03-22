extends Node2D

signal pushed

var spacePriority = 1

func _ready() -> void:
	setPushed(false)

func spacePressed():
	setPushed(true)
	SoundFX.getLayerSoundNode(0).playSounds()
	
	startTimers()

func spaceReleased():
	setPushed(false)
	pushed.emit()
	SoundFX.getLayerSoundNode(1).playSounds()
	
	stopTimers()

func setPushed(a:bool):
	$transform/button.visible = !a
	$transform/pushedButton.visible = a

func startTimers():
	if !GameGlobal.shopNodeRef.shopOpen:
		$timers/shopTimer.start()
		$timers/shopChargeTimer.start()

func stopTimers():
	if !GameGlobal.shopNodeRef.shopOpen:
		$timers/shopTimer.stop()
		$timers/shopChargeTimer.stop()





func _on_shop_timer_timeout() -> void:
	GameGlobal.shopOpened.emit()
	SoundFX.playLayerSoundNode(3)


func _on_shop_charge_timer_timeout() -> void:
	SoundFX.playAudioPlayer(1)
