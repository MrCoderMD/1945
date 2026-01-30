extends Area2D

var type:=0
var damage:=20
var points:=20
var speed:=100
var dirx:int

signal enemy2collision(pos:Object,type:int,damage:int,points:int)
signal ene2shoot(pos)

func _ready() -> void:
	if Global.wave>6:
		$Dir_Changer.start(randf_range(0.5,1.5))
		
func _process(delta: float) -> void:
	position+=Vector2(dirx,1)*(speed+Global.wave*10)*delta

func _on_dir_changer_timeout() -> void:
	dirx=randi_range(-1,1)
	if dirx==0:
		$Dir_Changer.start(randf_range(1,2)) # Replace with function body.
	else:
		$Dir_Changer.start(randf_range(0.5,1.5))

func _on_bullet_timer_timeout() -> void:
	ene2shoot.emit($EneBulletStartPos.global_position)
	$BulletTimer.start(1)


func _on_body_entered(_body: CharacterBody2D) -> void:
	enemy2collision.emit(position,type,damage,points)
	self.queue_free()
