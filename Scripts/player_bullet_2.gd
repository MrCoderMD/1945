extends Area2D

var speed=1350
signal explosion(type,pos,score)

func _process(delta: float) -> void:
	position+=Vector2(0,-1)*speed*delta

func _on_area_entered(area: Area2D) -> void:
	explosion.emit(area.type,area.global_position,area.points)
	area.queue_free()
	self.queue_free() # Replace with function body.
