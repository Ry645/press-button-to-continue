extends Control

@export var isCharging:bool = false
#TODO change charge per second periodically like ledge mogger roblox game using curve
@export var chargePerSecond = 0.25
@export var failChargeThreshold = 0.9

var spacePriority:int = 0

func _physics_process(delta: float) -> void:
	if isCharging:
		$chargeStat.alter(chargePerSecond * delta)

func spacePressed():
	if !isCharging:
		isCharging = true

func spaceReleased():
	if isCharging:
		isCharging = false
	else:
		return
	
	finishCharge()

func finishCharge():
	var amount
	if $chargeStat.currentVal > failChargeThreshold:
		amount = 1.0
		#TODO screen shake and effects
		print("ow")
	else:
		amount = convertChargeToDP($chargeStat.currentVal)
	GameGlobal.alterDP(amount)
	
	$chargeStat.currentVal = 0.0
	$chargeStat.alter(0)

func convertChargeToDP(x:float) -> int:
	# e^x
	var a:float = 164*x**4 - 202*x**3 + 95*x**2 - 8*x
	return int(a)


func _on_charge_stat_reached_max() -> void:
	spaceReleased()
