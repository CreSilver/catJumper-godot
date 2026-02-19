extends Control



func _ready() -> void:
	$Terrain/AnimationPlayer.get_animation("fountain").loop_mode = Animation.LOOP_LINEAR
	$Terrain/AnimationPlayer.play("fountain")


func _on_button_pressed() -> void:
	get_tree().quit()


func _on_start_game_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")


func _on_option_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/options.tscn")
