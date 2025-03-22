extends Control

signal decline
signal accept

var spacePriority:int = 1
var timeHeld:float = 0.0
var acceptTime:float = 2.0

var chargingAccept:bool = false

func _ready() -> void:
	$hbox/decline/declineBar.frame = 0
	$hbox/accept/acceptBar.value = 0.0

func _process(delta: float) -> void:
	if chargingAccept:
		timeHeld += delta
		$hbox/accept/acceptBar.value = timeHeld / acceptTime
	
	if timeHeld >= acceptTime:
		accept.emit()

func spacePressed():
	$chargeAcceptDelay.start()

func spaceReleased():
	if chargingAccept:
		stopChargingAccept()
	else:
		$disappearTimer.start()
		$hbox/decline/declineBar.frame += 1
		if $hbox/decline/declineBar.frame == 4:
			$disappearTimer.stop()
			decline.emit()

func startChargingAccept():
	chargingAccept = true

func stopChargingAccept():
	chargingAccept = false
	timeHeld = 0.0
	$hbox/accept/acceptBar.value = 0.0

func _on_space_timer_timeout() -> void:
	$hbox/decline/declineBar.frame = 0

func _on_charge_accept_delay_timeout() -> void:
	if Input.is_action_pressed("space"):
		startChargingAccept()
