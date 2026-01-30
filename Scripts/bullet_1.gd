extends Area2D

var speed=1000
signal explosion(type,pos,score)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass# Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position-=Vector2(0,1)*speed*delta

func _on_area_entered(area: Area2D) -> void:
	explosion.emit(area.type,area.global_position,area.points)
	area.queue_free()
	self.queue_free()
