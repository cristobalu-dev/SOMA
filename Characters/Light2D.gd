extends PointLight2D

var smooth = Vector2()

func look_pc():
	if SomaConsole.ingame == true:
		look_at(get_global_mouse_position())
	else:
		$".".rotation_degrees = 0


func _physics_process(delta):
	look_pc()
