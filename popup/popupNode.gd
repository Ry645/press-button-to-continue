extends Control

@export var popupTime:float = 1.0

func _ready() -> void:
	visible = false

func reveal():
	visible = true
	$timer.start(popupTime)

func setContent(content):
	var child = get_child(1)
	if child is Label:
		child.text = content

func updateWithContentAndReveal(content):
	setContent(content)
	reveal()

func _on_timer_timeout() -> void:
	visible = false
