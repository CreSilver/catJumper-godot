extends Control


var bus_index_master = AudioServer.get_bus_index("Master")
var bus_index_music = AudioServer.get_bus_index("Soundtrack")
var bus_index_picable = AudioServer.get_bus_index("PickupItems")


func _ready() -> void:
	$AnimationPlayer.get_animation("background_move").loop_mode = Animation.LOOP_LINEAR
	$AnimationPlayer.play("background_move")
	
	$HSlider.value = GameState.audio_bus1
	$HSlider2.value = GameState.audio_bus2
	$HSlider3.value = GameState.audio_bus3


func _on_main_menu_pressed() -> void:
	GameState._save_data()
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_h_slider_value_changed(value: float) -> void:
	var bus1_value = $HSlider.value
	GameState.audio_bus1 = bus1_value
	AudioServer.set_bus_volume_db(bus_index_master, linear_to_db(GameState.audio_bus1))


func _on_h_slider_2_value_changed(value: float) -> void:
	var bus2_value = $HSlider2.value
	GameState.audio_bus2 = bus2_value
	print(GameState.audio_bus2)
	AudioServer.set_bus_volume_db(bus_index_music, linear_to_db(GameState.audio_bus2))


func _on_h_slider_3_value_changed(value: float) -> void:
	var bus3_value = $HSlider3.value
	GameState.audio_bus3 = bus3_value
	AudioServer.set_bus_volume_db(bus_index_picable, linear_to_db(GameState.audio_bus3))
