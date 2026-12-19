extends CanvasLayer


func _process(_delta: float) -> void:
	$UI/score.text =  "Your score: " + str(GameState.player.score)
	$UI/Label.text = "Level " + str(GameState.player.current_lvl) + " completed"
	
	match GameState.player.current_lvl:
		1: $UI/score_best.text =  "Your best score: " + str(GameState.data.best_score_l01)
		2: $UI/score_best.text =  "Your best score: " + str(GameState.data.best_score_l02)
		3: $UI/score_best.text =  "Your best score: " + str(GameState.data.best_score_l03)



func _on_visibility_changed() -> void:
	if visible:
		_change_score()
		get_tree().paused = true



func _change_score() -> void:
	if GameState.player.current_lvl == 1 && (GameState.player.score > GameState.data.best_score_l01):
		GameState.data.best_score_l01 = GameState.player.score
		
	if GameState.player.current_lvl == 2 && (GameState.player.score > GameState.data.best_score_l02):
		GameState.data.best_score_l02 = GameState.player.score
		
	if GameState.player.current_lvl == 3 && (GameState.player.score > GameState.data.best_score_l03):
		GameState.data.best_score_l03 = GameState.player.score
		
	GameState.need_save = true


func _on_back_to_menu_pressed() -> void:
	get_tree().paused = false
	GameState._reset_player_to_default()
	get_tree().change_scene_to_file("res://scenes/level_select.tscn")
