extends StatNode
class_name TimerGame

var storedTime:float
var active:bool = false

func _process(delta: float) -> void:
	if active:
		alter(delta)

func startTimer():
	reset(0.0)
	active = true

func stopTimer():
	storedTime = currentVal
	active = false

func giveTimeString() -> String:
	return convertTimeSecondsToString(currentVal)

func giveStoredTimeString() -> String:
	return convertTimeSecondsToString(storedTime)

static func convertTimeSecondsToString(secs:float):
	var minutes:int = int(secs) / 60
	var seconds:int = int(secs) % 60
	var milliseconds:int = int(fmod(secs, 1.0) * 1000.0)
	var result = "%d:%d.%03d" % [minutes, seconds, milliseconds]
	
	if minutes == 0:
		result = "%d.%03d" % [seconds, milliseconds]
	
	return result

## necessary for timer to extend into infinity
func _clampStat():
	pass
