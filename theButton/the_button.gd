extends Node2D

signal pushed
signal released

var spacePriority = 1

func _ready() -> void:
	setPushed(false)
	
	GameGlobal.connect("shopOpened", Callable(self, "onShopOpen"))
	GameGlobal.connect("shopClosed", Callable(self, "onShopClosed"))

func spacePressed():
	setPushed(true)
	pushed.emit()
	SoundFX.getLayerSoundNode(0).playSounds()
	
	$ballRing.tryInteract()
	
	startTimers()

func spaceReleased():
	setPushed(false)
	released.emit()
	SoundFX.getLayerSoundNode(1).playSounds()
	
	checkHoldTimers()
	stopTimers()

func checkHoldTimers():
	#hold button stuff using timers
	if isChargeMeterActive() && !$timers/spamThresholdTimer.is_stopped():
		$chargeMeter/chargeMeterStat.alter(1)
		
		# close shop
		if $chargeMeter/chargeMeterStat.currentVal >= 6.0:
			GameGlobal.shopClosed.emit()
			SoundFX.playAudioPlayer(3)
		else:
			SoundFX.playAudioPlayer(2)

func setPushed(a:bool):
	$transform/button.visible = !a
	$transform/pushedButton.visible = a

func startTimers():
	if !GameGlobal.shopNodeRef.shopOpen:
		$timers/shopTimer.start()
		$timers/shopChargeTimer.start()
	
	$timers/spamThresholdTimer.start()

func stopTimers():
	if !GameGlobal.shopNodeRef.shopOpen:
		$timers/shopTimer.stop()
		$timers/shopChargeTimer.stop()
	
	$timers/spamThresholdTimer.stop()

func isChargeMeterActive():
	return GameGlobal.shopNodeRef.shopOpen



func _on_shop_timer_timeout() -> void:
	GameGlobal.shopOpened.emit()
	SoundFX.playLayerSoundNode(3)


func _on_shop_charge_timer_timeout() -> void:
	SoundFX.playAudioPlayer(1)


func onShopOpen():
	$lerpPositionOverTimeNode.setPositions(false)
	$chargeMeter/lerpPositionOverTimeNode.setPositions(false)
	
	$chargeMeter/chargeMeterStat.reset(0.0)


func onShopClosed():
	$lerpPositionOverTimeNode.setPositions(true)
	$chargeMeter/lerpPositionOverTimeNode.setPositions(true)
