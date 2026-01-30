extends Node

var config=ConfigFile.new()
const SETTINGS_FILE_PATH = "user://settings.ini"

func _ready() -> void:
	if !FileAccess.file_exists(SETTINGS_FILE_PATH):
		config.set_value("sound","music_volume",100)
		config.set_value("sound","sfx_volume",100)
		
		config.set_value("gameplay","movement_type",1)
		config.set_value("gameplay","joystick_deadzone_radius",72)
		
		config.save(SETTINGS_FILE_PATH)
		
	else:
		config.load(SETTINGS_FILE_PATH)
		
func save_music_setting(key:String,value:int):
	config.set_value("sound",key,value)
	config.save(SETTINGS_FILE_PATH)
	
func save_gameplay_settings(key:String,value:int):
	config.set_value("gameplay",key,value)
	config.save(SETTINGS_FILE_PATH)
	
func load_music_settings():
	var music_settings={}
	for key in config.get_section_keys("sound"):
		music_settings[key]=config.get_value("sound",key)
	return music_settings
		
func load_gameplay_settings():
	var gameplay_settings={}
	for key in config.get_section_keys("gameplay"):
		gameplay_settings[key]=config.get_value("gameplay",key)
	return gameplay_settings
