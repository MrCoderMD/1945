extends Area2D

var speed:=75

func _process(delta: float) -> void:
	position+=Vector2(0,1)*speed*delta
	


func _on_body_entered(body: CharacterBody2D) -> void:
	if !body.isfirerateincreased:
		body.firerate*=1.5
		body.isfirerateincreased=true # Replace with function body.
	self.queue_free()
