extends Node2D


func _physics_process(delta):
	$Label.text = str(get_global_mouse_position())
