extends Node

#DECLARATION
# actual playing info
var player_score = 0
var level_played = 0

# saved data
var save_path = "user://catjump.save"
var best_score_l01 = 0
var best_score_l02 = 0
var best_score_l03 = 0

var pre_bs_l01 = 0
var pre_bs_l02 = 0
var pre_bs_l03 = 0

var audio_bus1 = 1
var audio_bus2 = 0.398
var audio_bus3 = 0.451

# Preload
var pause_menu = preload("res://scenes/pause_menu.tscn")
var level_sector_menu = preload("res://scenes/level_select.tscn")
var option_menu = preload("res://scenes/options.tscn")
#END OF DECLARATION


func _ready() -> void:
	_load()


func _process(_delta: float) -> void:
	if pre_bs_l01 != best_score_l01:
		_save_data()
		_load()


func _save_data():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	file.store_var(best_score_l01)
	file.store_var(best_score_l02)
	file.store_var(best_score_l03)
	
	file.store_var(audio_bus1)
	file.store_var(audio_bus2)
	file.store_var(audio_bus3)
	print(audio_bus2)
	print("Your data was succesfully saved.")


func _load():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		print("Saved data found. Data is now loading from save file into memory.")
		
		# Loading variables from file
		best_score_l01 = file.get_var(best_score_l01)
		best_score_l02 = file.get_var(best_score_l02)
		best_score_l03 = file.get_var(best_score_l03)
		
		audio_bus1 = file.get_var(audio_bus1)
		audio_bus2 = file.get_var(audio_bus2)
		audio_bus3 = file.get_var(audio_bus3)
		
		# Check if audio is saved or not if not it will set audio to default
		if audio_bus1 == null:
			audio_bus1 = 1
		if audio_bus2 == null:
			audio_bus2 = 0.398
		if audio_bus3 == null:
			audio_bus3 = 0.451
		
		# Set audio value to saved value
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(audio_bus1))
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Soundtrack"), linear_to_db(audio_bus2))
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("PickupItems"), linear_to_db(audio_bus3))
		
		# Set pre best score to same value as saved best score
		pre_bs_l01 = best_score_l01
		pre_bs_l02 = best_score_l02
		pre_bs_l03 = best_score_l03
	else:
		print("No save data found")
		_save_data()
		print("Save data file was automaticly created.")
