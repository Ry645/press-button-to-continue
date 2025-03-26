extends AnimatedSprite2D

func _ready() -> void:
	stop()
	$animatedSprite2d.stop()
	
	play()
	$animatedSprite2d.play()
