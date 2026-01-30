extends Area2D

signal enemy5collision(pos:Vector2,type:int,damage:int,points:int)

var target:Vector2
var direction:=(target-position)/(target-position).length()

var area:Vector2i

var can_invert=true

var type:=0
var damage:=20
var points:=30
var speed:=240

func _ready() -> void:
	area=get_viewport().get_visible_rect().size

func _process(delta: float) -> void:
	position+=direction*(speed+Global.wave*10)*delta
	if position.y>area.y-32:
		if can_invert:
			target=get_node("/root/Level/Player").global_position
			direction=(target-position)/(target-position).length()
			$AnimatedSprite2D.play("PlaneFlip")
			can_invert=false

func _on_animated_sprite_2d_animation_finished() -> void:
	$AnimatedSprite2D.play("InvertFly")

func _on_body_entered(_body: CharacterBody2D) -> void:
	enemy5collision.emit(position,type,damage,points) # Replace with function body.
	self.queue_free()
