extends Control

func _ready() -> void:
	$label.visible = false
	await get_tree().create_timer(2.0).timeout
	$label.visible = true
	SoundFX.playLayerSoundNode(2)
