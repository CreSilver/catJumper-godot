extends Control



func _ready() -> void:
	$AnimationPlayer.get_animation("background_move").loop_mode = Animation.LOOP_LINEAR
	$AnimationPlayer.play("background_move")
	
func _process(_delta: float) -> void:
	$Panel/L1.text = "Your best score: " + str(GameState.data.best_score_l01)
	$Panel2/L2.text = "Your best score: " + str(GameState.data.best_score_l02)
	$Panel3/L3.text = "Your best score: " + str(GameState.data.best_score_l03)


func _on_back_to_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_level_1_pressed() -> void:
	GameState.change_to_scene = 1
	get_tree().change_scene_to_file("res://scenes/loading.tscn")


func _on_level_2_pressed() -> void:
	pass # Replace with function body.


func _on_level_3_pressed() -> void:
	pass # Replace with function body.
