extends Area2D

var speed=900
signal explosion(type,pos,score)

func _process(delta: float) -> void:
	position+=Vector2(cos((rotation_degrees-float(90))*PI/180),sin((rotation_degrees-float(90))*PI/180))*speed*delta

func _on_area_entered(area: Area2D) -> void:
	explosion.emit(area.type,area.global_position,area.points) # Replace with function body.
	area.queue_free()
	self.queue_free()
