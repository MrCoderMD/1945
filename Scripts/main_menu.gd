extends Control

var level:=load("res://Scenes/level.tscn")

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_packed(level) # Replace with function body.


func _on_quit_button_pressed() -> void:
	get_tree().quit() # Replace with function body.


func _on_option_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/options.tscn") # Replace with function body.
