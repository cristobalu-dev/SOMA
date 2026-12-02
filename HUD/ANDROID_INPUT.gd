extends CanvasLayer

func _physics_process(delta):
	if SomaConsole.ingame == false:
		$Node2D.visible = false
	else:
		$Node2D.visible = true
