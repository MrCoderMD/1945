extends Control

signal Continue

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Pause"):
		Continue.emit()

func _on_continue_button_pressed() -> void:
	Continue.emit() # Replace with function body.

func _on_quit_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn") # Replace with function body.
