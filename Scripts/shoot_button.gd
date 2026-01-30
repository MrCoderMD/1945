extends TouchScreenButton

#func _input(event: InputEvent) -> void:
	#if event is InputEventScreenTouch:
		#if event.pressed:
			#event.index+=1
		#else:
			#event.index-=1
