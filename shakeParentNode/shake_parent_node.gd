extends Node

var isShaking:bool = false
signal shakeEnd

@export var maxStrength:float = 30.0
@export var shakeFade:float = 5.0

@export var rotationStrength:float = 10.0
@export var rotationFade:float = 5.0

var shakeStrength:float = 0.0
var rotationAmount:float = 0.0

func applyShake():
	shakeStrength = maxStrength
	rotationAmount = rotationStrength
	isShaking = true

func randomOffset():
	return Vector2(randf_range(-shakeStrength, shakeStrength), randf_range(-shakeStrength, shakeStrength))

func randomRotation():
	return randf_range(-rotationAmount, rotationAmount)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if shakeStrength > 0.0:
		shakeStrength = lerpf(shakeStrength, 0, shakeFade * delta)
		rotationAmount = lerpf(rotationAmount, 0, rotationFade * delta) 
		get_parent().position = randomOffset()
		get_parent().rotation = randomRotation()
	else:
		if isShaking:
			shakeEnd.emit()
			isShaking = false
