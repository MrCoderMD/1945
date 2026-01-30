extends HBoxContainer

signal PlayerRespawn(x,y)

func _ready() -> void:
	print("loaded")
	
func _life_update(life:int):
	PlayerRespawn.emit(get_viewport().get_visible_rect().size.x/2,get_viewport().get_visible_rect().size.y-32)
	if life>0:
		print("lives updated")
		for i in $LivesCounter/LivesCount.get_children():
			i.queue_free()
			
		for i in life:
			var lives=TextureRect.new()
			lives.texture=load("res://sprites/Others/life.png")
			$LivesCounter/LivesCount.add_child(lives)
			
		_health_update(100)
	else:
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")
		
		

func _health_update(health:int):
	$HealthCounter/HealthBar.size.x=health*1.26
	print("health updated")

func _score_update(points):
	$ScoreCounter/ScoreCount.text=str(points)
	Global.score=points
