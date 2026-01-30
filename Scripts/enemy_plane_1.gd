extends Area2D

var type:=0
var damage:=10
var points:=10
var speed:=200
var dirs=[-1,0,1]
var dirx=0
signal enemy1collision(pos:Object,type:int,damage:int,points:int)

func _ready() -> void:
	if Global.wave>5:
		$Dir_Changer.start(randf_range(0.5,1.5))

func _process(delta: float) -> void:
	position+=Vector2(dirx,1)*(speed+Global.wave*10)*delta
		
func _on_body_entered(_body: CharacterBody2D) -> void:
	enemy1collision.emit(position,type,damage,points) # Replace with function body.
	self.queue_free()


func _on_dir_changer_timeout() -> void:
	dirx=dirs[randi_range(0,2)]
	if dirx==0:
		$Dir_Changer.start(randf_range(1,2))
	else:
		$Dir_Changer.start(randf_range(0.5,1.5))
