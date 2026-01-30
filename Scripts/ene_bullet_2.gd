extends Area2D

var speed=200
var damage=20
var direction:Vector2
signal bulletcollision(damage)

func _process(delta: float) -> void:
	position+=direction*speed*delta

func _on_body_entered(_body: CharacterBody2D) -> void:
	bulletcollision.emit(damage)
	self.queue_free() # Replace with function body.
