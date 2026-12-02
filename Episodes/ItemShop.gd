extends CanvasLayer


func _physics_process(delta):
	if SomaConsole.money < 10:
		$Item_Shop/Panel/Object1.modulate.a8 = 100
	else:
		$Item_Shop/Panel/Object1.modulate.a8 = 255


	if SomaConsole.money < 50:
		$Item_Shop/Panel/Object2.modulate.a8 = 100
	else:
		$Item_Shop/Panel/Object2.modulate.a8 = 255

	if SomaConsole.money < 125:
		$Item_Shop/Panel/Object3.modulate.a8 = 100
	else:
		$Item_Shop/Panel/Object3.modulate.a8 = 255


	if SomaConsole.money < 250:
		$Item_Shop/Panel/Object4.modulate.a8 = 100
	else:
		$Item_Shop/Panel/Object4.modulate.a8 = 255
