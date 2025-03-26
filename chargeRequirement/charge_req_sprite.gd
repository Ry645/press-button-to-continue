extends AnimatedSprite2D

var chargeToProgress:Dictionary[int, float] = {
	0 : 0.0,
	1 : 0.365,
	2 : 0.477,
	3 : 0.574,
	4 : 0.677,
	5 : 1.0,
}

func _ready() -> void:
	stop()
	$animatedSprite2d.stop()
	
	play()
	$animatedSprite2d.play()

func setCharge(amount:int):
	$animatedSprite2d.set_instance_shader_parameter("progress", chargeToProgress.get(amount))
