extends Area2D

var speed:=75
signal powerup(power)

func _process(delta: float) -> void:
	position+=Vector2(0,1)*speed*delta
	


func _on_body_entered(_body: CharacterBody2D) -> void:
	powerup.emit("M") # Replace with function body.
	self.queue_free()
