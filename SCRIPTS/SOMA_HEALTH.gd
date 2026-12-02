extends CanvasLayer

var soma = 100


func aim_visible():
	$Aiming/Aim.visible = true

func aim_no_visible():
	$Aiming/Aim.visible = false

func _physics_process(delta):
	
	
	if SomaConsole.ingame == true and SomaConsole.HealthBarOn == true:
		$Node2D/SomaBar.visible = true
	else:
		$Node2D/SomaBar.visible = false
	$Node2D/SomaBar/Node2D/SomaProgressBar.value = soma
	
	if soma >= 100:
		soma = 100
	if soma <= 0:
		soma = 0


func _on_Timer_timeout():
	if SomaConsole.ingame == true and SomaConsole.HealthBarOn == true:
		soma -= 2
		
