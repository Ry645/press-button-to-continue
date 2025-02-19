extends Node2D



func _on_play_button_pressed() -> void:
	GameGlobal.loadLevelSelect()


func _on_save_and_exit_game_button_pressed() -> void:
	GameGlobal.exitGame()
