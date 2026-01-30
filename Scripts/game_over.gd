extends Control

var level_scene:=load("res://Scenes/level.tscn")
var main_menu:=load("res://Scenes/main_menu.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/score.text+=str(Global.score)
	$VBoxContainer/wave.text+=str(Global.wave) # Replace with function body.

func _on_continue_button_pressed() -> void:
	get_tree().change_scene_to_packed(level_scene) # Replace with function body.


func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_packed(main_menu) # Replace with function body.
