extends CanvasLayer


func _process(_delta: float) -> void:
	$UI/score.text =  "Your score: " + str(GameState.player_score)
	$UI/Label.text = "Level " + str(GameState.level_played) + " completed"
	
	if GameState.level_played == 1:
		$UI/score_best.text =  "Your best score: " + str(GameState.best_score_l01)
	elif GameState.level_played == 2:
		$UI/score_best.text =  "Your best score: " + str(GameState.best_score_l02)
	elif GameState.level_played == 3:
		$UI/score_best.text =  "Your best score: " + str(GameState.best_score_l03)



func _on_visibility_changed() -> void:
	if visible:
		if GameState.level_played == 1:
			if GameState.player_score > GameState.best_score_l01:
				GameState.best_score_l01 = GameState.player_score
	
		if GameState.level_played == 2:
			if GameState.player_score > GameState.best_score_l02:
				GameState.best_score_l02 = GameState.player_score
			
		if GameState.level_played == 3:
			if GameState.player_score > GameState.best_score_l03:
				GameState.best_score_l03 = GameState.player_score
			
			
		get_tree().paused = true


func _on_back_to_menu_pressed() -> void:
	get_tree().paused = false
	GameState.player_score = 0
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
