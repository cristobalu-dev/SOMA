extends Node2D

@export var animation = 1


func camera():
	if animation == 0:
		var mouse_pos = get_global_mouse_position()
		$Camera2D.drag_horizontal_offset = (mouse_pos.x - global_position.x) / (1280 / 1.5)
		$Camera2D.drag_vertical_offset = (mouse_pos.y - global_position.y) / (720 / 1.2)
	else:
		pass


func _physics_process(delta):
	
	camera()
	
	if SomaHealth.soma >= 30:
		$Anim/Torso1/Cabeza/Life.color = Color(0,1,1,1)
	else:
		$Anim/Torso1/Cabeza/Life.color = Color(1,0,0,1)
	
	
	
	if SomaConsole.skin == 0:
		#Cabeza
		$Anim/Torso1/Cabeza.frame = 32
		
		#Torsos
		$Anim/Torso1.frame = 40
		$Anim/Torso1/Torso2.frame = 48
		
		#BrazoDerecho
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 72
		$Anim/Torso1/Brazo1/Brazo2.frame = 64
		$Anim/Torso1/Brazo1.frame = 56
		
		#BrazoIzquierdo
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 72
		$Anim/Torso1/Brazo4/Brazo5.frame = 64
		$Anim/Torso1/Brazo4.frame = 56
		
		#PiernaIzquierda
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 96
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 88
		$Anim/Torso1/Torso2/Pierna4.frame = 80
		
		#PiernaDerecha
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 96
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 88
		$Anim/Torso1/Torso2/Pierna1.frame = 80

	if SomaConsole.skin == 1:
		#Cabeza
		$Anim/Torso1/Cabeza.frame = 33
		
		#Torsos
		$Anim/Torso1.frame = 41
		$Anim/Torso1/Torso2.frame = 49
		
		#BrazoDerecho
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 73
		$Anim/Torso1/Brazo1/Brazo2.frame = 65
		$Anim/Torso1/Brazo1.frame = 57
		
		#BrazoIzquierdo
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 73
		$Anim/Torso1/Brazo4/Brazo5.frame = 65
		$Anim/Torso1/Brazo4.frame = 57
		
		#PiernaIzquierda
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 97
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 89
		$Anim/Torso1/Torso2/Pierna4.frame = 81
		
		#PiernaDerecha
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 97
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 89
		$Anim/Torso1/Torso2/Pierna1.frame = 81
		
	if SomaConsole.skin == 2:
		#Cabeza
		$Anim/Torso1/Cabeza.frame = 34
		
		#Torsos
		$Anim/Torso1.frame = 42
		$Anim/Torso1/Torso2.frame = 50
		
		#BrazoDerecho
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 74
		$Anim/Torso1/Brazo1/Brazo2.frame = 66
		$Anim/Torso1/Brazo1.frame = 58
		
		#BrazoIzquierdo
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 74
		$Anim/Torso1/Brazo4/Brazo5.frame = 66
		$Anim/Torso1/Brazo4.frame = 58
		
		#PiernaIzquierda
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 98
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 90
		$Anim/Torso1/Torso2/Pierna4.frame = 82
		
		#PiernaDerecha
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 98
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 90
		$Anim/Torso1/Torso2/Pierna1.frame = 82
		
	if SomaConsole.skin == 3:
		#Cabeza
		$Anim/Torso1/Cabeza.frame = 35
		
		#Torsos
		$Anim/Torso1.frame = 43
		$Anim/Torso1/Torso2.frame = 51
		
		#BrazoDerecho
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 75
		$Anim/Torso1/Brazo1/Brazo2.frame = 67
		$Anim/Torso1/Brazo1.frame = 59
		
		#BrazoIzquierdo
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 75
		$Anim/Torso1/Brazo4/Brazo5.frame = 67
		$Anim/Torso1/Brazo4.frame = 59
		
		#PiernaIzquierda
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 99
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 91
		$Anim/Torso1/Torso2/Pierna4.frame = 83
		
		#PiernaDerecha
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 99
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 91
		$Anim/Torso1/Torso2/Pierna1.frame = 83
		
	if SomaConsole.skin == 4:
		#Cabeza
		$Anim/Torso1/Cabeza.frame = 36
		
		#Torsos
		$Anim/Torso1.frame = 44
		$Anim/Torso1/Torso2.frame = 52
		
		#BrazoDerecho
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 76
		$Anim/Torso1/Brazo1/Brazo2.frame = 68
		$Anim/Torso1/Brazo1.frame = 60
		
		#BrazoIzquierdo
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 76
		$Anim/Torso1/Brazo4/Brazo5.frame = 68
		$Anim/Torso1/Brazo4.frame = 60
		
		#PiernaIzquierda
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 100
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 92
		$Anim/Torso1/Torso2/Pierna4.frame = 84
		
		#PiernaDerecha
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 100
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 92
		$Anim/Torso1/Torso2/Pierna1.frame = 84

	if SomaConsole.skin == 5:
		#Cabeza
		$Anim/Torso1/Cabeza.frame = 37
		
		#Torsos
		$Anim/Torso1.frame = 45
		$Anim/Torso1/Torso2.frame = 53
		
		#BrazoDerecho
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 77
		$Anim/Torso1/Brazo1/Brazo2.frame = 69
		$Anim/Torso1/Brazo1.frame = 61
		
		#BrazoIzquierdo
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 77
		$Anim/Torso1/Brazo4/Brazo5.frame = 69
		$Anim/Torso1/Brazo4.frame = 61
		
		#PiernaIzquierda
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 101
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 93
		$Anim/Torso1/Torso2/Pierna4.frame = 85
		
		#PiernaDerecha
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 101
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 93
		$Anim/Torso1/Torso2/Pierna1.frame = 85


	#HOMBRE O MUJER
	if SomaConsole.male == 0:
		$Anim/Torso1/BRAGA.visible = false
		$Anim/Torso1/Cabeza/Barba.visible = true
	if SomaConsole.male == 1:
		$Anim/Torso1/BRAGA.visible = true
		$Anim/Torso1/Cabeza/Barba.visible = false
	
	#ESTILO DE PEINADO
	if SomaConsole.male == 0:
		if SomaConsole.hair == 0:
			$Anim/Torso1/Cabeza/Hair.frame = 16
		if SomaConsole.hair == 1:
			$Anim/Torso1/Cabeza/Hair.frame = 17
		if SomaConsole.hair == 2:
			$Anim/Torso1/Cabeza/Hair.frame = 18
		if SomaConsole.hair == 3:
			$Anim/Torso1/Cabeza/Hair.frame = 19
		if SomaConsole.hair == 4:
			$Anim/Torso1/Cabeza/Hair.frame = 20
		if SomaConsole.hair == 5:
			$Anim/Torso1/Cabeza/Hair.frame = 21
	if SomaConsole.male == 1:
		if SomaConsole.hair == 0:
			$Anim/Torso1/Cabeza/Hair.frame = 24
		if SomaConsole.hair == 1:
			$Anim/Torso1/Cabeza/Hair.frame = 25
		if SomaConsole.hair == 2:
			$Anim/Torso1/Cabeza/Hair.frame = 26
		if SomaConsole.hair == 3:
			$Anim/Torso1/Cabeza/Hair.frame = 27
		if SomaConsole.hair == 4:
			$Anim/Torso1/Cabeza/Hair.frame = 28
		if SomaConsole.hair == 5:
			$Anim/Torso1/Cabeza/Hair.frame = 29
	
	
	
	
	
	#SOMBREROS
	if SomaConsole.hat == 0:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat00 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 0
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
		else:
			if SomaConsole.buy_hat00 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 0
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 1:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat01 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 1
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 1
		else:
			if SomaConsole.buy_hat01 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 1
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 2:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat02 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 2
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 2
		else:
			if SomaConsole.buy_hat02 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 2
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
				
	if SomaConsole.hat == 3:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat03 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 3
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 3
		else:
			if SomaConsole.buy_hat03 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 3
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 4:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat04 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 4
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 4
		else:
			if SomaConsole.buy_hat04 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 4
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0


	if SomaConsole.hat == 5:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat05 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 5
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 5
		else:
			if SomaConsole.buy_hat05 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 5
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
	
	
	if SomaConsole.hat == 6:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat06 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 6
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 6
		else:
			if SomaConsole.buy_hat06 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 6
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
	

	if SomaConsole.hat == 7:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat07 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 7
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 7
		else:
			if SomaConsole.buy_hat07 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 7
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0


	if SomaConsole.hat == 8:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat08 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 8
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 8
		else:
			if SomaConsole.buy_hat08 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 8
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 9:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat09 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 9
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 9
		else:
			if SomaConsole.buy_hat09 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 9
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 10:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat10 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 10
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 10
		else:
			if SomaConsole.buy_hat10 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 10
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
				
	if SomaConsole.hat == 11:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat11 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 11
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 11
		else:
			if SomaConsole.buy_hat11 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 11
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 12:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat12 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 12
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 12
		else:
			if SomaConsole.buy_hat12 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 12
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0


	if SomaConsole.hat == 13:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat13 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 13
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 13
		else:
			if SomaConsole.buy_hat13 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 13
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
	
	
	if SomaConsole.hat == 14:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat14 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 14
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 14
		else:
			if SomaConsole.buy_hat14 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 14
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
	

	if SomaConsole.hat == 15:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat15 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 15
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 15
		else:
			if SomaConsole.buy_hat15 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 15
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 16:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat16 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 242
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 242
		else:
			if SomaConsole.buy_hat16 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 242
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 17:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat17 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 243
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 243
		else:
			if SomaConsole.buy_hat16 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 243
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 18:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat18 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 244
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 244
		else:
			if SomaConsole.buy_hat16 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 244
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 19:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat19 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 245
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 245
		else:
			if SomaConsole.buy_hat16 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 245
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
				
	if SomaConsole.hat == 20:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat20 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 246
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 246
		else:
			if SomaConsole.buy_hat16 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 246
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0

	if SomaConsole.hat == 21:
		if SomaConsole.shopping == true:
			if SomaConsole.buy_hat20 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 247
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 247
		else:
			if SomaConsole.buy_hat16 == true:
				$Anim/Torso1/Cabeza/Hat.frame = 247
			else:
				$Anim/Torso1/Cabeza/Hat.frame = 0
				
	
	if animation == 0:
		pass
	else:
		$Camera2D.current = false
	if animation == 1:
		$AnimationTree["parameters/Movement/current"] = 0
	if animation == 2:
		$AnimationTree["parameters/Movement/current"] = 1
	if animation == 3:
		$AnimationTree["parameters/Movement/current"] = 2
	if animation == 4:
		$AnimationTree["parameters/Movement/current"] = 3
