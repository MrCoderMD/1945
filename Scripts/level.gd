extends Node2D

signal PlayerPosition(pos)

var points:int
var wave:int
var PlayerBullet=[load("res://Scenes/bullet1.tscn"),load("res://Scenes/player_bullet_2.tscn"),load("res://Scenes/player_bullet_3.tscn")]
var PowerUp:=[load("res://Scenes/power_up_m.tscn"),load("res://Scenes/power_up_s.tscn"),load("res://Scenes/power_up_r.tscn"),load("res://Scenes/power_up_1up.tscn"),load("res://Scenes/power_up_b.tscn")]
var Bullet:=[load("res://Scenes/bullet1.tscn"),load("res://Scenes/enemy_bullet_1.tscn"),load("res://Scenes/enemy_bullet_2.tscn")]
var Planes:=[load("res://Scenes/enemy_plane_1.tscn"),load("res://Scenes/enemy_plane_2.tscn"),load("res://Scenes/enemy_plane_3.tscn"),load("res://Scenes/enemy_plane_4.tscn"),load("res://Scenes/enemy_plane_5.tscn")]
var Explsns:=[load("res://Scenes/explosion_1.tscn"),load("res://Scenes/explosion_2.tscn")]
var Pause=load("res://Scenes/pause_menu.tscn")
var Movements=[load("res://Scenes/d_pad.tscn"),load("res://Scenes/joy_stick.tscn")]
var spawn_min_x:=32
var spawn_max_x:=1248
var wavetimemultiplier=10
var FireRate={"D":[480],"M":[600,800],"S":[400,600]}
var Magazine={"D":[50],"M":[100,250],"S":[80,150]}
var Reload={"D":3,"M":4,"S":5}
var mbulletpos=[Vector2(-16,0),Vector2(16,0)]
var is_wave:=false
var pause
var area:Vector2
var jsdis:Vector2
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var music_settings=Configfile.load_music_settings()
	var gameplay_settings=Configfile.load_gameplay_settings()
	get_tree().paused=false
	points=0
	wave=1
	area=get_viewport().get_visible_rect().size
	$Player.connect("AmmoUpdate",_on_ammo_update)
	$Player.connect("Reload",_on_reload)
	$Player.connect("FinishReload",_on_reload_finish)
	get_tree().call_group("UI","_life_update",$Player.lives)
	get_tree().call_group("UI","_health_update",$Player.health)
	get_tree().call_group("UI","_score_update",points)
	get_tree().call_group("UI","_wave_update",wave)
	$CanvasLayer/AmmoAndReload/AmmoCounter/Ammo.text="Weopon:"+$Player.powerup+" Level:"+str($Player.powerlevel)+" Ammo:"+str($Player.ammo)+"/"+str($Player.magazine)
	$PowerUpTimer.start(30)
	var movement_button=Movements[gameplay_settings["movement_type"]].instantiate()
	movement_button.scale=Vector2(0.75,0.75)
	movement_button.position=Vector2(192,area.y-192)
	if gameplay_settings["movement_type"]==1:
		movement_button.connect("joystickpressed",_on_joystick_pressed)
	$CanvasLayer/WaveCounter.text="WAVE "+str(Global.wave)+" STARTED"
	$WaveCooldown.start(2)
	$IslandTimer.start(3)
	_on_player_powerup("D")
	$Controls.add_child(movement_button)
	$BgMusic.volume_linear=music_settings["music_volume"]/100
	$Explsn1.volume_linear=music_settings["sfx_volume"]/100
	$Explsn2.volume_linear=music_settings["sfx_volume"]/100

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Pause"):
		get_tree().paused=true
		pause=Pause.instantiate()
		self.add_child(pause)
		pause.connect("Continue",_on_continue)

func _on_joystick_pressed(distance):
	jsdis=distance
	
func _on_continue():
	get_tree().paused=false
	self.remove_child(pause)

func _on_reload():
	$CanvasLayer/AmmoAndReload/Reload.text="Reloading"
	
func _on_reload_finish():
	$CanvasLayer/AmmoAndReload/Reload.text=""
		
func _on_ammo_update():
	$CanvasLayer/AmmoAndReload/AmmoCounter/Ammo.text="Weopon:"+$Player.powerup+" Level:"+str($Player.powerlevel)+" Ammo:"+str($Player.ammo)+"/"+str($Player.magazine)

func _on_player_bullet(pos: Variant) -> void:
	if $Player.powerup=="D":
		var bullet=PlayerBullet[0].instantiate()
		bullet.position=pos
		bullet.connect("explosion",_on_plane_explosion)
		$Bullets.add_child(bullet)
	
	elif $Player.powerup=="M":
		if $Player.powerlevel==1:
			var bullet=PlayerBullet[1].instantiate()
			bullet.connect("explosion",_on_plane_explosion)
			bullet.position=pos
			$Bullets.add_child(bullet)
		else:
			for i in 2:
				var bullet=PlayerBullet[1].instantiate()
				bullet.connect("explosion",_on_plane_explosion)
				bullet.position=pos+mbulletpos[i-1]
				$Bullets.add_child(bullet)
				
				
				
		
	elif $Player.powerup=="S":
		var bulletrotation=[11.25,0,-11.25,22.5,-22.5]
		var bulletcount=3 if $Player.powerlevel==1 else 5
		for n in bulletcount:
			var bullet=PlayerBullet[2].instantiate()
			bullet.global_position=pos
			bullet.rotation_degrees=bulletrotation[n]
			bullet.connect("explosion",_on_plane_explosion)
			$Bullets.add_child(bullet)
	
func _on_plane_explosion(type,pos,score):
	var explsn=Explsns[type].instantiate()
	explsn.position=pos
	points+=score
	get_tree().call_group("UI","_score_update",points)
	$Explosions.add_child(explsn)
	$Explsn1.play()


func _on_ene_1_timer_timeout() -> void:
	var plane=Planes[0].instantiate()
	plane.position=Vector2(randf_range(spawn_min_x,spawn_max_x),-16)	 # Replace with function body.
	$Planes.add_child(plane)
	plane.connect("enemy1collision",_on_enemy_collision)
	if is_wave:
		$EnemyTimers/Ene1Timer.start(randf_range(1,2)*randf_range(1,1.5))
	else:
		$EnemyTimers/Ene1Timer.paused=true
	
func _on_enemy_collision(pos,type,damage,score):
	_on_plane_explosion(type,pos,score)
	if !$Player.invulnurable:
		$Player.health-=damage
		get_tree().call_group("UI","_health_update",$Player.health)
		if $Player.health<=0:
			_on_player_respawn()

func _on_ene_2_timer_timeout() -> void:
	var plane=Planes[1].instantiate()
	$Planes.add_child(plane)
	plane.position=Vector2(randf_range(spawn_min_x,spawn_max_x),-16) # Replace with function body.
	plane.connect("enemy2collision",_on_enemy_collision)
	plane.connect("ene2shoot",_on_ene2_shoot)
	if is_wave:
		$EnemyTimers/Ene2Timer.start(randf_range(1,2)*randf_range(1,2))
	
func _on_ene2_shoot(pos):
	if pos.y<$Player.position.y:
		var bullet=Bullet[1].instantiate()
		bullet.global_position=pos
		$Bullets.add_child(bullet)
		bullet.connect("bulletcollision",_on_bullet_collision)
	
func _on_bullet_collision(damage):
	if !$Player.invulnurable:
		$Player.health-=damage
		get_tree().call_group("UI","_health_update",$Player.health)
		if $Player.health<=0:
			_on_player_respawn()


func _on_ene_3_timer_timeout() -> void:
	var plane=Planes[2].instantiate()
	plane.position=Vector2(randf_range(spawn_min_x,spawn_max_x),-16)
	$Planes.add_child(plane) # Replace with function body.
	plane.connect("enemy3collision",_on_enemy_collision)
	plane.connect("ene3shoot",_on_ene3_shoot) # Replace with function body.
	if is_wave:
		$EnemyTimers/Ene3Timer.start(randf_range(1,2)*randf_range(1.5,3))
	
func _on_ene3_shoot(pos):
	if pos.y<$Player.position.y:
		PlayerPosition.emit($Player.position)
		var bullet=Bullet[2].instantiate()
		bullet.global_position=pos
		bullet.direction=($Player.position-pos)/($Player.position-pos).length()
		$Bullets.add_child(bullet)
		bullet.connect("bulletcollision",_on_bullet_collision)


func _on_ene_4_timer_timeout() -> void:# Replace with function body.
	var startpos=Vector2(int(randf_range(spawn_min_x,spawn_max_x)),area.y+32)
	var planeposition=$Player.position
	for n in 5:
		var plane=Planes[3].instantiate()
		plane.position=startpos
		plane.direction=(planeposition-startpos)/(planeposition-startpos).length()
		$Planes.add_child(plane)
		plane.connect("enemy4collision",_on_enemy_collision)
		await get_tree().create_timer(0.25).timeout
	if is_wave:
		$EnemyTimers/Ene4Timer.start(randf_range(1,2)*randf_range(2,4))

func _on_player_respawn():
	if $Player.lives>=1:
		var pos=$Player.position
		$Player.position=Vector2(-100,-550)
		var playerexplosion=Explsns[1].instantiate()
		$Explsn2.play()
		playerexplosion.position=pos
		$Player.collision_layer=4
		$Player.health=100
		$Explosions.add_child(playerexplosion)
		await get_tree().create_timer(2.0).timeout
		$Player.position=Vector2(640,572)
		$Player.lives-=1
		get_tree().call_group("UI","_life_update",$Player.lives)
		$Player.health=100
		get_tree().call_group("UI","_health_update",$Player.health)
		$Player.collision_layer=2
		get_tree().call_group("Player","_ready")
		get_tree().call_group("Player","make_invulnerable")
		_on_player_powerup("D")
	else:
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")



func _on_ene_5_timer_timeout() -> void:
	var startpos=Vector2(int(randf_range(16,area.x-16)),-32)
	var target=Vector2(randf_range(spawn_min_x,spawn_max_x),area.y)
	for n in 5:
		var plane=Planes[4].instantiate()
		plane.position=startpos
		plane.target=target
		plane.direction=(plane.target-startpos)/(plane.target-startpos).length()
		$Planes.add_child(plane)
		plane.connect("enemy5collision",_on_enemy_collision)
		await get_tree().create_timer(0.25).timeout # Replace with function body.
	if is_wave:	
		$EnemyTimers/Ene4Timer.start(randf_range(1,2)*randf_range(2.5,5))

func _on_power_up_timer_timeout() -> void:
	var powerupvalue=randi_range(0,4)
	var powerup=PowerUp[powerupvalue].instantiate()
	powerup.global_position=Vector2(randf_range(spawn_min_x,spawn_max_x),-16)
	if powerupvalue <2:
		powerup.connect("powerup",_on_player_powerup)
	$PowerUps.add_child(powerup)
	$PowerUpTimer.start(randi_range(3,6)*10)


func _on_player_powerup(power):
	if $Player.powerup==power:
		if $Player.powerup!="D":
			$Player.powerlevel=2
	else:
		$Player.powerup=power
		$Player.powerlevel=1
	$Player.firerate=FireRate[$Player.powerup][$Player.powerlevel-1]
	$Player.reload=Reload[$Player.powerup]
	$Player.magazine=Magazine[$Player.powerup][$Player.powerlevel-1]
	$Player.ammo=$Player.magazine
	_on_ammo_update()
	$Player.can_shoot=true
	$Player.isfirerateincreased=false

func _on_wave_cooldown_timeout() -> void:
	$CanvasLayer/WaveCounter.text=""
	$WaveDuration.start(wavetimemultiplier*Global.wave) # Replace with function body.
	is_wave=true
	for planetimer in $EnemyTimers.get_children():
		planetimer.paused=false
	$EnemyTimers/Ene1Timer.start(3)
	if Global.wave>=2:
		$EnemyTimers/Ene2Timer.start(6)
		if Global.wave>=3:
			$EnemyTimers/Ene3Timer.start(9)
			if Global.wave>=4:
				$EnemyTimers/Ene4Timer.start(12)
				if Global.wave>=5:
					$EnemyTimers/Ene5Timer.start(15)

func _on_wave_duration_timeout() -> void:
	for planetimer in $EnemyTimers.get_children():
		planetimer.paused=true
	is_wave=false
	$WaveCooldown.start(5)
	wave+=1
	get_tree().call_group("UI","_wave_update",wave)
	$CanvasLayer/WaveCounter.text="WAVE "+str(Global.wave)+" STARTED"


func _on_island_timer_timeout() -> void:
	var island=load("res://Scenes/island.tscn").instantiate()
	$Islands.add_child(island)
	$IslandTimer.start(randi_range(3,6)) # Replace with function body.


func _on_bg_music_finished() -> void:
	$BgMusic.play() # Replace with function body.
