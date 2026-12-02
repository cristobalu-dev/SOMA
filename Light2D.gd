extends PointLight2D


# Declare member variables here. Examples:

func _physics_process(delta):

	var look_vc = Vector2(0,0)
	look_vc.x = Input.get_action_strength("Aimright") - Input.get_action_strength("Aimleft")
	look_vc.y = Input.get_action_strength("Aimdown") - Input.get_action_strength("Aimup")
	look_at(position + look_vc)
