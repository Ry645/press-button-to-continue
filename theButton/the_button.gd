extends Node2D
class_name TheButton

signal pushed
signal released

var spacePriority = 1

func _ready() -> void:
	setPushed(false)
	
	GameGlobal.connect("shopOpened", Callable(self, "onShopOpen"))
	GameGlobal.connect("shopClosed", Callable(self, "onShopClosed"))
	GameGlobal.connect("shopDeclinePurchase", Callable(self, "onShopDecline"))
	
	GameGlobal.alterPatience.connect(Callable(self, "onAlterPatience"))
	GameGlobal.heIsComing.connect(Callable(self, "whenHeIsComing"))
	
	print($ballRing.global_position)

func spacePressed():
	setPushed(true)
	pushed.emit()
	SoundFX.getLayerSoundNode(0).playSounds()
	
	$ballRing.tryInteract()
	$buttonShield.tryInteract()
	
	startTimers()

func spaceReleased():
	setPushed(false)
	released.emit()
	SoundFX.getLayerSoundNode(1).playSounds()
	
	checkHoldTimers()
	stopTimers()

func checkHoldTimers():
	# spam threshold timer if statement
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
	if !GameGlobal.shopNodeRef.shopOpen && !GameGlobal.combatEnabled:
		$timers/shopTimer.start()
		$timers/shopChargeTimer.start()
	
	if GameGlobal.shopNodeRef.shopOpen:
		# WARNING continues to buy things when hold button down, may be a bad thing, but may be convenient
		$timers/buyTimer.start()
		$timers/buySoundTimer.start()
	
	$timers/spamThresholdTimer.start()

func stopTimers():
	#if !GameGlobal.shopNodeRef.shopOpen:
	$timers/shopTimer.stop()
	$timers/shopChargeTimer.stop()
	$timers/buyTimer.stop()
	$timers/buySoundTimer.stop()
	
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


func _on_buy_timer_timeout() -> void:
	if GameGlobal.combatEnabled:
		return
	GameGlobal.buttonBuyItem.emit(int($chargeMeter/chargeMeterStat.currentVal))
	$timers/buySoundTimer.start()


func _on_buy_sound_timer_timeout() -> void:
	if GameGlobal.combatEnabled:
		return
	if $chargeMeter/chargeMeterStat.currentVal > 0.0:
		SoundFX.playAudioPlayer(9)

func onShopDecline():
	%shakeParentNode.applyShake()
	$chargeMeter/chargeMeterStat.reset(0.0)

func onAlterPatience(patience:float):
	if patience > 0:
		$transform/shakeParentNode.applyShake()
		SoundFX.playAudioPlayer(11)

func whenHeIsComing(yes:bool):
	if yes:
		GameGlobal.setCombatEnabled.emit(true)
		GameGlobal.setPeaceMode.emit(true)
	Util.setEnabled(self, !yes)
