extends Node2D

var speed:=125
var textures:=[load("res://sprites/Islands/island1.png"),load("res://sprites/Islands/island2.png"),load("res://sprites/Islands/island3.png")]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D.texture=textures[randi_range(0,2)] # Replace with function body.
	position=Vector2(randf_range(64,get_viewport().get_visible_rect().size.x-64),-64)
	rotation=randf_range(0,360)
	scale=Vector2(2,2)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y+=speed*delta
