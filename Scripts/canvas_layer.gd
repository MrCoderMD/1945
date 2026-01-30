extends Control


func _ready() -> void:
	pass
	
func _life_update(life:int):
	for i in $Scorecounter/Lives.get_children():
		i.queue_free()
	if life<=3:
		for i in life:
			var lives=TextureRect.new()
			lives.texture=load("res://sprites/Others/life.png")
			$Scorecounter/Lives.add_child(lives)
	else:
		var lifecount=Label.new()
		lifecount.label_settings=load("res://theme_font_settings.tres")
		lifecount.text="x"+str(life)
		var lives=TextureRect.new()
		lives.texture=load("res://sprites/Others/life.png")
		$Scorecounter/Lives.add_child(lives)
		$Scorecounter/Lives.add_child(lifecount)	
		

func _health_update(health:int):
	$Scorecounter/HealthBar.set_value_no_signal(health)

func _score_update(points):
	Global.score=points
	$Scorecounter/Score.text=str(Global.score)
	
func _wave_update(wave):
	Global.wave=wave
	$Scorecounter/Wave.text="WAVE:"+str(Global.wave)
