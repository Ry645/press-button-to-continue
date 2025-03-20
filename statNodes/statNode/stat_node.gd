extends Node
class_name StatNode


signal reachedZero
signal reachedMax
signal updated(currentVal, minVal, maxVal)

@export var currentVal:float = 100.0
@export var minVal:float = 0.0
@export var maxVal:float = 100.0

@export var noChange:bool = false

func _ready():
	await get_tree().physics_frame
	emitUpdate()

func alter(amount):
	if noChange:
		return
	
	currentVal += amount
	if currentVal <= minVal:
		reachedZero.emit()
	if currentVal >= maxVal:
		reachedMax.emit()
	
	_clampStat()
	
	emitUpdate()

func _clampStat():
	currentVal = clamp(currentVal, minVal, maxVal)

func emitUpdate():
	updated.emit(currentVal, minVal, maxVal)

func reset(currentValue:float, minimumValue:float = minVal, maximumValue:float = maxVal):
	currentVal = currentValue
	minVal = minimumValue
	maxVal = maximumValue
	emitUpdate()
