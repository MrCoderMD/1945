extends Area2D

signal ene3shoot(pos)
signal enemy3collision(pos:Object,type:int,damage:int,points:int)

var type:=0
var damage:=30
var points:=40
var speed:=75
var dirx:=0

func _ready() -> void:
	if Global.wave>7:
		$Dir_Changer.start(randf_range(1,2))

func _process(delta: float) -> void:
	position+=Vector2(0,1)*(speed+Global.wave*10)*delta
	
func _on_ene_3_shoot_timer_timeout() -> void:
	ene3shoot.emit($BulletStartPos.global_position) # Replace with function body.
	$Ene3ShootTimer.start(1.5)


func _on_body_entered(_body: CharacterBody2D) -> void:
	enemy3collision.emit(position,type,damage,points) # Replace with function body.
	self.queue_free()


func _on_dir_changer_timeout() -> void:
	dirx=randi_range(-1,1)
	if dirx==0:
		$Dir_Changer.start(randf_range(1,2)) # Replace with function body.
	else:
		$Dir_Changer.start(randf_range(0.5,1.5))
