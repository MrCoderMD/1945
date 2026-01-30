extends Area2D

var type:=0
var damage:=20
var points:=50
var speed:=200
var direction:Vector2

signal enemy4collision(pos:Object,type:int,damage:int,points:int)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position+=direction*(speed+Global.wave*10)*delta

func _on_body_entered(_body: CharacterBody2D) -> void:
	enemy4collision.emit(position,type,damage,points)
	self.queue_free() # Replace with function body.
