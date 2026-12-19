extends Node

#DECLARATION
var need_save:bool = false
var change_to_scene:int = 0
# 0 = ManiMenu
# 1, 2, 3 = GameMaps

# paths
var save_path = "user://catjump.save"

# structures
@onready var player:GameData.GameStats = GameData.GameStats.new()
@onready var data:GameData.Save = GameData.Save.new()
#END OF DECLARATION



func _ready() -> void:
	_load()



func _process(_delta: float) -> void:
	if need_save:
		_save_data()
		need_save = false



func _save_data():
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	
	file.store_var(data.best_score_l01)
	file.store_var(data.best_score_l02)
	file.store_var(data.best_score_l03)
	file.store_var(data.audio_bus1)
	file.store_var(data.audio_bus2)
	file.store_var(data.audio_bus3)
	
	print("Your data was succesfully saved.")



func _load():
	if FileAccess.file_exists(save_path):
		var file = FileAccess.open(save_path, FileAccess.READ)
		print("Saved data found. Data is now loading from save file into memory.")
		
		# Loading variables from file
		data.best_score_l01 = file.get_var(data.best_score_l01)
		data.best_score_l02 = file.get_var(data.best_score_l02)
		data.best_score_l03 = file.get_var(data.best_score_l03)
		data.audio_bus1 = file.get_var(data.audio_bus1)
		data.audio_bus2 = file.get_var(data.audio_bus2)
		data.audio_bus3 = file.get_var(data.audio_bus3)
		
		# Set audio value to saved value
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db(data.audio_bus1))
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Soundtrack"), linear_to_db(data.audio_bus2))
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index("PickupItems"), linear_to_db(data.audio_bus3))
	else:
		print("No save data found")
		_save_data()
		print("Save data file was automaticly created.")



func _reset_player_to_default() -> void:
	GameState.player.score = 0
	GameState.player.life = 4
	GameState.player.current_lvl = 0
