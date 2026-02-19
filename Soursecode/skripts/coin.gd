extends Area2D



func _ready() -> void:
	$Animation01.get_animation("coin").loop_mode = Animation.LOOP_LINEAR
	$Animation02.get_animation("move").loop_mode = Animation.LOOP_LINEAR
	$Animation01.play("coin")
	$Animation02.play("move")


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("player"):
		$PointLight2D.visible = false
		$AudioStreamPlayer2D.play()
		$Hitbox.set_deferred("disabled", true)
		$Coin.visible = false
		$Timer.start()


func _on_timer_timeout() -> void:
	#print("je mrtev")
	queue_free()
