extends Area2D

var speed=300
var damage:=10

signal bulletcollision(damage)

func _process(delta):
	position+=Vector2(0,1)*speed*delta

func _on_body_entered(_body: CharacterBody2D) -> void:
	bulletcollision.emit(damage) # Replace with function body.
	self.queue_free()
