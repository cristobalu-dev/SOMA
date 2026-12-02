extends Node2D

func _process(delta):
	position = lerp(position, get_global_mouse_position(), 0.4)
