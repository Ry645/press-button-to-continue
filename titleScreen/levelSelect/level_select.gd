extends Node2D



func _on_button_pressed() -> void:
	GameGlobal.loadLevel(0)


func _on_button_2_pressed() -> void:
	GameGlobal.loadLevel(1)


func _on_button_3_pressed() -> void:
	GameGlobal.loadLevel(2)

func goBack():
	GameGlobal.loadTitleScreen()
