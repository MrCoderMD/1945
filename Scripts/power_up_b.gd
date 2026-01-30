extends Area2D

var speed:=75

func _process(delta: float) -> void:
	position+=Vector2(0,1)*speed*delta
	


func _on_body_entered(_body: Node2D) -> void:
	get_tree().call_group("Player","make_invulnerable") # Replace with function body.
	self.queue_free()
