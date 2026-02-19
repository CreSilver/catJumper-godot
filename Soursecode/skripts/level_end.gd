extends Node2D


func _ready() -> void:
	$AnimationPlayer.get_animation("flag").loop_mode = Animation.LOOP_LINEAR
	$AnimationPlayer.play("flag")
