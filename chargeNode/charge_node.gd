extends Control

@export var isCharging:bool = false
#TODO change charge per second periodically like ledge mogger roblox game using curve
@export var chargePerSecond = 25.0

func _physics_process(delta: float) -> void:
	if isCharging:
		$chargeStat.alter(chargePerSecond * delta)

func spacePressed():
	isCharging = true

func spaceReleased():
	isCharging = false
	
	finishCharge()

func finishCharge():
	var amount = convertChargeToDP($chargeStat.currentVal)
	$dpStat.alter(amount)

func convertChargeToDP(x:float) -> int:
	# e^x
	return int(exp(x))
