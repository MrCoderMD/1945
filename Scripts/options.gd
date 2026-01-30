extends Control
@onready var mslider:=$VBoxContainer/MarginContainer/Sound/HBoxContainer/MusicSlider
@onready var sfxslider:=$VBoxContainer/MarginContainer/Sound/HBoxContainer2/SfxSlider
@onready var movement:=$VBoxContainer/MarginContainer/Gameplay/HBoxContainer/Label2
@onready var radii:=$VBoxContainer/MarginContainer/Gameplay/HBoxContainer2/RadiiSlider
@onready var mslidervalue:=$VBoxContainer/MarginContainer/Sound/HBoxContainer/Music2
@onready var sfxslidervalue:=$VBoxContainer/MarginContainer/Sound/HBoxContainer2/Sfx2
@onready var radiivalue:=$VBoxContainer/MarginContainer/Gameplay/HBoxContainer2/Label2

var movement_type=["DPAD","JOYSTICK"]
var is_joystick_enabled:bool
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var music_settings=Configfile.load_music_settings()
	var gameplay_settings=Configfile.load_gameplay_settings()
	mslider.value=music_settings["music_volume"]
	sfxslider.value=music_settings["sfx_volume"]
	movement.text=movement_type[gameplay_settings["movement_type"]]
	is_joystick_enabled=bool(gameplay_settings["movement_type"])
	radii.value=gameplay_settings["joystick_deadzone_radius"]
	mslidervalue.text=str(mslider.value)
	sfxslidervalue.text=str(sfxslider.value)
	radiivalue.text=str(radii.value)

func _on_movement_setter_pressed() -> void:
	is_joystick_enabled=!is_joystick_enabled
	movement.text=movement_type[int(is_joystick_enabled)] # Replace with function body.

func _on_music_slider_value_changed(value: float) -> void:
	mslidervalue.text=str(mslider.value)

func _on_sfx_slider_value_changed(value: float) -> void:
	sfxslidervalue.text=str(sfxslider.value)

func _on_radii_slider_value_changed(value: float) -> void:
	radiivalue.text=str(radii.value)

func _on_setting_save_button_pressed() -> void:
	Configfile.save_music_setting("music_volume",mslider.value)
	Configfile.save_music_setting("sfx_volume",sfxslider.value)
	Configfile.save_gameplay_settings("movement_type",is_joystick_enabled)
	Configfile.save_gameplay_settings("joystick_deadzone_radius",radii.value)
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
