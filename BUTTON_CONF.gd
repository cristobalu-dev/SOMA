extends Button

var config = null
@export var on = false


func _on_SWITCH_BUTTON_pressed():

	$AnimationTree.set("parameters/OneShot/active", true)


func _on_SWITCH_BUTTON_mouse_entered():
	$AnimationTree["parameters/ANIM/current"] = 0


func _on_SWITCH_BUTTON_mouse_exited():
	$AnimationTree["parameters/ANIM/current"] = 1


func _on_SWITCH_BUTTON_toggled(button_pressed):
	if $".".button_pressed == true:
		on = true
	else:
		on = false

func _physics_process(delta):
	
	on = config
	
	
	if on == true:
		if SomaConsole.es == true:
			$Panel/Label.text = "Sí"
		else:
			$Panel/Label.text = "On"
		$AnimationTree["parameters/ONOFF/current"] = 0
	else:
		if SomaConsole.es == true:
			$Panel/Label.text = "No"
		else:
			$Panel/Label.text = "Off"
		$AnimationTree["parameters/ONOFF/current"] = 1

