extends Sprite2D


func _process(delta):
		if SomaConsole.gun == false:
			look_at(get_global_mouse_position())
		else:
			$".".rotation_degrees = 90
