extends Area2D

var speed:=75

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position+=Vector2(0,1)*speed*delta
	



func _on_body_entered(body: CharacterBody2D) -> void:
	body.lives+=1
	get_tree().call_group("UI","_life_update",body.lives)
	self.queue_free() # Replace with function body.
