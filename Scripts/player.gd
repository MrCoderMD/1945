extends CharacterBody2D

signal AmmoUpdate()
signal Reload()
signal FinishReload()
signal bullet(pos)

var health:=100
var lives:=3
var speed=750
var can_shoot:=true
var is_reloading:=false
var powerup:String
var powerlevel:int
var isfirerateincreased:=false
var magazine:int
var reload:int
var firerate:=480
var invulnurable:bool
var ammo:int
var cooldown:=float(60)/float(firerate)
var direction:Vector2

func _ready() -> void:
	powerlevel=1
	make_invulnerable()
	
func _process(_delta: float) -> void:
	direction=Input.get_vector("Left","Right","Up","Down")
	if direction==Vector2.ZERO:
		direction=get_node("/root/Level").jsdis
	velocity=direction*speed
	move_and_slide()
	if Input.is_action_pressed("Shoot"):
		if can_shoot:
			bullet.emit($BulletStartPos.global_position)
			ammo-=1
			AmmoUpdate.emit()
			can_shoot=false
			if ammo<=0:
				_reload()
			else:
				$BulletTimer.start(cooldown)
		
	if Input.is_action_just_pressed("Reload"):
		_reload()
		
func _on_bullet_timer_timeout() -> void:
	if is_reloading:
		is_reloading=false
		FinishReload.emit()
		ammo=magazine
	can_shoot=true
	AmmoUpdate.emit() # Replace with function body.
		
func make_invulnerable():
	invulnurable=true
	$AnimatedSprite2D.play("invincible")
	$InvulnerbilityTimer.start(5)

func _reload():
	$BulletTimer.start(reload)
	Reload.emit()
	is_reloading=true
	can_shoot=false


func _on_invulnerbility_timer_timeout() -> void:
	invulnurable=false
	$AnimatedSprite2D.play("default")
	 # Replace with function body.
