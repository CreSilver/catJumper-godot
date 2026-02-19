extends CanvasLayer


func _input(event):
	if event.is_action_pressed("esc"):
		if not get_tree().paused:
			get_tree().paused = true
			$UI.visible = true
		else:
			get_tree().paused = false
			$UI.visible = false


func _on_back_to_menu_pressed() -> void:
	get_tree().paused = false
	$UI.visible = false
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_resume_pressed() -> void:
	get_tree().paused = false
	$UI.visible = false
