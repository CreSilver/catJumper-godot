extends Node2D

func _ready() -> void:
	$AnimationPlayer.get_animation("background_move").loop_mode = Animation.LOOP_LINEAR
	$AnimationPlayer.play("background_move")
	await get_tree().process_frame
	
	
	match GameState.change_to_scene:
		0: 
			print("Unxpected problem. Scene changed to main menu.")
			get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
		1: 
			_reset_change_state()
			print("level_01")
			get_tree().change_scene_to_file("res://scenes/level_01.tscn")
		2: 
			_reset_change_state()
		3: 
			_reset_change_state()


func _reset_change_state() -> void: GameState.change_to_scene = 0
