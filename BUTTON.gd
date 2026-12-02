extends Button




func _on_PAGE1_BUTTON5_mouse_entered():
	$AnimationTree["parameters/ANIM/current"] = 0


func _on_PAGE1_BUTTON5_mouse_exited():
	$AnimationTree["parameters/ANIM/current"] = 1

func _on_BUTTON_01_pressed():
	$AnimationTree.set("parameters/OneShot/active", true)

