extends Node2D


func _ready() -> void:
	GameState._reset_player_to_default()
	GameState.player.current_lvl = 1
