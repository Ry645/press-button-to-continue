extends StatControlNode


func _onUpdate(currentVal, minVal, maxVal):
	updateProgressBar(currentVal, minVal, maxVal)
	updateLabel(currentVal, minVal, maxVal)

func updateProgressBar(currentVal, minVal, maxVal):
	$progressBar.max_value = maxVal
	$progressBar.min_value = minVal
	$progressBar.value = currentVal

func updateLabel(currentVal, _minVal, maxVal):
	$label.text = "%d/%d" % [currentVal, maxVal]
