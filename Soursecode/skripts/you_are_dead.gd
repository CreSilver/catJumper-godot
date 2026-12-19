extends CanvasLayer


func _on_back_to_menu_pressed() -> void:
	GameState._reset_player_to_default()
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
