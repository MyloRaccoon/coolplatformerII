extends Control


func _on_btn_quit_pressed() -> void:
	get_tree().quit()


func _on_btn_play_pressed() -> void:
	Global.start_game()
