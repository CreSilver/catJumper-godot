extends Node2D


var fullscreen_action: String = "toggle_fullscreen"


func _ready():
	DisplayServer.window_set_mode(_load_fullscreen_mode())


func _process(_delta):
	if Input.is_action_just_pressed(fullscreen_action):
		var current := DisplayServer.window_get_mode()
		var new_mode := (
			DisplayServer.WINDOW_MODE_WINDOWED if current == DisplayServer.WINDOW_MODE_FULLSCREEN
			else DisplayServer.WINDOW_MODE_FULLSCREEN
		)
		_update_fullscreen_mode(new_mode)


func _load_fullscreen_mode() -> int:
	var save_file := FileAccess.open("user://fullscreen_mode.save", FileAccess.READ)
	if save_file:
		var saved := save_file.get_line()
		return int(saved)
	return DisplayServer.WINDOW_MODE_WINDOWED


func _update_fullscreen_mode(mode: int):
	DisplayServer.window_set_mode(mode)
	var save_file := FileAccess.open("user://fullscreen_mode.save", FileAccess.WRITE)
	if save_file:
		save_file.store_line(str(mode))
