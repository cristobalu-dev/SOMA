extends Node2D

var code_one = false
var code_two = false
var code_three = false
var code_four = false
var code_five = false




func random_code():
	randomize()
	var code = int(randf_range(0,5))
	match code:
		1:
			code_one = true
			SomaConsole.code = 1111
		2:
			code_two = true
			SomaConsole.code = 2222
		3:
			code_three = true
			SomaConsole.code = 3333
		4:
			code_four = true
			SomaConsole.code = 4444
		_:
			code_five = true
			SomaConsole.code = 5555
	randomize()
	var gold = int(randf_range(0,4))
	match gold:
		1:
			$Panel4/GeoTermicRifle.visible = false
			$Panel4/Dinero.visible = true
			$Panel4/Dinero/Gold.frame = 0
			monedas = 0
		2:
			$Panel4/Dinero.visible = true
			$Panel4/GeoTermicRifle.visible = false
			$Panel4/Dinero/Gold.frame = 1
			monedas = 1
		3:
			$Panel4/Dinero.visible = true
			$Panel4/GeoTermicRifle.visible = false
			$Panel4/Dinero/Gold.frame = 2
			monedas = 2
		_:
			$Panel4/Dinero.visible = false
			$Panel4/GeoTermicRifle.visible = true
func code_1():
	if lock == true:
		
		if next == 5:
			if key_1 == 1:
				if key_2 == 1:
					if key_3 == 1:
						if key_4 == 1:
							lock = false
							$Objects_Animation.play("Bunker")
							$Panel3/Back/Pantalla/Code_1.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_2.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_3.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_4.set("theme_override_colors/font_color",Color(0,1,0.13,1))

func code_2():
	if lock == true:
		
		if next == 5:
			if key_1 == 2:
				if key_2 == 2:
					if key_3 == 2:
						if key_4 == 2:
							lock = false
							$Objects_Animation.play("Bunker")
							$Panel3/Back/Pantalla/Code_1.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_2.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_3.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_4.set("theme_override_colors/font_color",Color(0,1,0.13,1))

func code_3():
	if lock == true:
		
		if next == 5:
			if key_1 == 3:
				if key_2 == 3:
					if key_3 == 3:
						if key_4 == 3:
							lock = false
							$Objects_Animation.play("Bunker")
							$Panel3/Back/Pantalla/Code_1.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_2.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_3.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_4.set("theme_override_colors/font_color",Color(0,1,0.13,1))

func code_4():
	if lock == true:
		
		if next == 5:
			if key_1 == 4:
				if key_2 == 4:
					if key_3 == 4:
						if key_4 == 4:
							lock = false
							$Objects_Animation.play("Bunker")
							$Panel3/Back/Pantalla/Code_1.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_2.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_3.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_4.set("theme_override_colors/font_color",Color(0,1,0.13,1))

func code_5():
	if lock == true:
		
		if next == 5:
			if key_1 == 5:
				if key_2 == 5:
					if key_3 == 5:
						if key_4 == 5:
							lock = false
							$Objects_Animation.play("Bunker")
							$Panel3/Back/Pantalla/Code_1.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_2.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_3.set("theme_override_colors/font_color",Color(0,1,0.13,1))
							$Panel3/Back/Pantalla/Code_4.set("theme_override_colors/font_color",Color(0,1,0.13,1))



func _ready():
	act_one()
	random_code()
	$MrCharlesPLAYER/MrCharlesBODY/Camera2D.enabled = true
	SomaConsole.ingame = true
	pass

func act_one():
	$MrCharlesPLAYER.position.x = -142
	$MrCharlesPLAYER.position.y = 200
	$Objects_Animation.play("Elevator")



var monedas = 0
var reclamar_gold = false
var glassitem = false
var axeitem = false
var gunitem = false
var flashlightitem = false
var bullets = false

var geo_rifle = false
var knife_upgrade = false



func Support():
	$Panel/Objeto4/CollisionShape2D.disabled = true
	$Panel/Objeto4/Precio4.visible = false
func Weapon():
	$Panel/Objeto1/Precio.visible = false
	$Panel/Objeto2/Precio2.visible = false
	$Panel/Objeto3/Precio3.visible = false
	$Panel/Objeto2/CollisionShape2D.disabled = true
	$Panel/Objeto1/CollisionShape2D.disabled = true
	$Panel/Objeto3/CollisionShape2D.disabled = true


func _physics_process(delta):
	
	
	if SomaConsole.episode == 0:
		$Path2D/PathFollow2D/Elevador/Mapa.text = "EPSILON"
	if SomaConsole.episode == 1:
		$Path2D/PathFollow2D/Elevador/Mapa.text = "DELTA"
	if SomaConsole.episode == 2:
		$Path2D/PathFollow2D/Elevador/Mapa.text = "GAMMA"
	if SomaConsole.episode == 3:
		$Path2D/PathFollow2D/Elevador/Mapa.text = "BETA"
	if SomaConsole.episode == 4:
		if SomaConsole.es == true:
			$Path2D/PathFollow2D/Elevador/Mapa.text = "ALFA"
		else:
			$Path2D/PathFollow2D/Elevador/Mapa.text = "ALPHA"


func _input(event):
	
	if Input.is_action_just_pressed("ESCAPE"):
		get_tree().change_scene_to_file("res://SCENES/MainMenu.tscn")
	
	if Input.is_action_just_pressed("INTERACT") and glassitem == true:
		if SomaConsole.money < 10 and SomaConsole.boughtBrokenGlass == false:
			if SomaConsole.es == true:
				$Panel/Objeto1/Precio.text = "[center][color=#FFE600]¡Dinero insuficiente!"
			else:
				$Panel/Objeto1/Precio.text = "[center][color=#FFE600]insufficient money!"
		if SomaConsole.money < 25 and SomaConsole.boughtBrokenGlass == true:
			if SomaConsole.es == true:
				$Panel/Objeto1/Precio.text = "[center][color=#FFE600]¡Dinero insuficiente!"
			else:
				$Panel/Objeto1/Precio.text = "[center][color=#FFE600]insufficient money!"
		if SomaConsole.money > 10 and SomaConsole.boughtBrokenGlass == false:
			if SomaConsole.boughtBrokenGlass == false and SomaConsole.UpgradeBrokenGlass == false:
				$Panel/Objeto1/Vidrio.frame = 8
				SomaConsole.money -= 10
				knife_upgrade = true
				SomaConsole.boughtBrokenGlass = true
				if SomaConsole.money > 25 and SomaConsole.boughtBrokenGlass == true and knife_upgrade == true:
					if SomaConsole.boughtBrokenGlass == true and knife_upgrade == true:
						Weapon()
						SomaConsole.money -= 25
						SomaConsole.UpgradeBrokenGlass = true
			if SomaConsole.boughtBrokenGlass == true and knife_upgrade == false:
				if SomaConsole.es == true:
					$Panel/Objeto1/Precio.text = "[center][color=#FFE600]Comprado."
				else:
					$Panel/Objeto1/Precio.text = "[centr][color=#FFE600]Bought."
			if SomaConsole.boughtBrokenGlass == true and knife_upgrade == true:
				if SomaConsole.es == true:
					$Panel/Objeto1/Precio.text = "[center][color=#FFE600]Mejorado.."
				else:
					$Panel/Objeto1/Precio.text = "[centr][color=#FFE600]Upgraded."

	if Input.is_action_just_pressed("INTERACT") and axeitem == true:
		if SomaConsole.money < 50:
			if SomaConsole.es == true:
				$Panel/Objeto2/Precio2.text = "[center][color=#FFE600]¡Dinero insuficiente!"
			else:
				$Panel/Objeto2/Precio2.text = "[center][color=#FFE600]insufficient money!"
		if SomaConsole.money > 50:
			Weapon()
			SomaConsole.money -= 50
			SomaConsole.boughtAxe = true

	if Input.is_action_just_pressed("INTERACT") and bullets == true:
		if SomaConsole.money < 20 and SomaConsole.boughtGun == true:
			if SomaConsole.es == true:
				$Panel/Objeto5/Precio5.text = "[center][color=#FFE600]¡Dinero insuficiente!"
			else:
				$Panel/Objeto5/Precio5.text = "[center][color=#FFE600]insufficient money!"

		if SomaConsole.boughtGun == false:
			if SomaConsole.es == true:
				$Panel/Objeto5/Precio5.text = "[center][color=#FFE600]¡Compra la Pistola primero!"
			else:
				$Panel/Objeto5/Precio5.text = "[center][color=#FFE600]Buy the Gun first!"

		if SomaConsole.bullets == 30 and SomaConsole.boughtGun == true:
			if SomaConsole.es == true:
				$Panel/Objeto5/Precio5.text = "[center][color=#FFE600]¡Ya tienes la cantidad máxima!"
			else:
				$Panel/Objeto5/Precio5.text = "[center][color=#FFE600]You already have the maximum amount!"
		if SomaConsole.money > 20 and SomaConsole.bullets < 30 and SomaConsole.boughtGun == true:
			SomaConsole.money -= 20
			SomaConsole.bullets += 15


	if Input.is_action_just_pressed("INTERACT") and gunitem == true:
		if SomaConsole.money < 200:
			if SomaConsole.es == true:
				$Panel/Objeto3/Precio3.text = "[center][color=#FFE600]¡Dinero insuficiente!"
			else:
				$Panel/Objeto3/Precio3.text = "[center][color=#FFE600]insufficient money!"
		if SomaConsole.money > 200:
			Weapon()
			SomaConsole.gun = true
			SomaConsole.money -= 200
			SomaConsole.boughtGun = true



	if Input.is_action_just_pressed("INTERACT") and flashlightitem == true:
		if SomaConsole.money < 25:
			if SomaConsole.es == true:
				$Panel/Objeto4/Precio4.text = "[center][color=#FFE600]¡Dinero insuficiente!"
			else:
				$Panel/Objeto4/Precio4.text = "[center][color=#FFE600]insufficient money!"
		if SomaConsole.money > 25:
			Support()
			SomaConsole.money -= 25
			SomaConsole.boughtFlashlight = true

func _on_Objeto1_body_entered(body):
	glassitem = true
	$Panel/Objeto1.modulate.a8 = 255
	if SomaConsole.es == true:
		if SomaConsole.boughtBrokenGlass == false and SomaConsole.UpgradeBrokenGlass == false:
			if SomaConsole.es == true:
				$Panel/Objeto1/Precio.text = "[center]Comprar [color=#FFE600]Cristal Roto [color=#FFFFFF]por [color=#00FFFF]10"
			else:
				$Panel/Objeto1/Precio.text = "[center]Buy [color=#FFE600]Broken Glass [color=#FFFFFF]by [color=#00FFFF]10"
		if SomaConsole.boughtBrokenGlass == true and SomaConsole.UpgradeBrokenGlass == false:
			if SomaConsole.es == true:
				$Panel/Objeto1/Precio.text = "[center]Mejorar a[color=#FFE600]Cuchillo [color=#FFFFFF]por [color=#00FFFF]25"
			else:
				$Panel/Objeto1/Precio.text = "[center]Upgrade to[color=#FFE600]Knife [color=#FFFFFF]by [color=#00FFFF]25"

func _on_Objeto1_body_exited(body):
	glassitem = false
	$Panel/Objeto1.modulate.a8 = 100
	$Panel/Objeto1/Precio.text = "[center][color=#00FFFF]10"


func _on_Objeto2_body_entered(body):
	axeitem = true
	$Panel/Objeto2.modulate.a8 = 255
	if SomaConsole.es == true:
		$Panel/Objeto2/Precio2.text = "[center]Comprar [color=#FFE600]Hacha [color=#FFFFFF]por [color=#00FFFF]50"
	else:
		$Panel/Objeto2/Precio2.text = "[center]Buy [color=#FFE600]Axe [color=#FFFFFF]by [color=#00FFFF]50"


func _on_Objeto2_body_exited(body):
	axeitem = false
	$Panel/Objeto2.modulate.a8 = 100
	$Panel/Objeto2/Precio2.text = "[center][color=#00FFFF]50"


func _on_Objeto3_body_entered(body):
	gunitem = true
	$Panel/Objeto3.modulate.a8 = 255
	if SomaConsole.es == true:
		$Panel/Objeto3/Precio3.text = "[center]Comprar [color=#FFE600]Pistola [color=#FFFFFF]por [color=#00FFFF]200"
	else:
		$Panel/Objeto3/Precio3.text = "[center]Buy [color=#FFE600]Gun [color=#FFFFFF]by [color=#00FFFF]200"


func _on_Objeto3_body_exited(body):
	gunitem = false
	$Panel/Objeto3.modulate.a8 = 100
	$Panel/Objeto3/Precio3.text = "[center][color=#00FFFF]200"


func _on_Objeto4_body_exited(body):
	flashlightitem = false
	$Panel/Objeto4.modulate.a8 = 100
	$Panel/Objeto4/Precio4.text = "[center][color=#00FFFF]25"


func _on_Objeto4_body_entered(body):
	flashlightitem = true
	$Panel/Objeto4.modulate.a8 = 255
	if SomaConsole.es == true:
		$Panel/Objeto4/Precio4.text = "[center]Comprar [color=#FFE600]Linterna [color=#FFFFFF]por [color=#00FFFF]25"
	else:
		$Panel/Objeto4/Precio4.text = "[center]Buy [color=#FFE600]Flashlight [color=#FFFFFF]by [color=#00FFFF]25"


func _on_Money_body_entered(body):
	SomaConsole.money += 50


func _on_Objeto5_body_entered(body):
	bullets = true
	$Panel/Objeto5.modulate.a8 = 255
	if SomaConsole.es == true:
		$Panel/Objeto5/Precio5.text = "[center]Comprar [color=#FFE600]15 Balas [color=#FFFFFF]por [color=#00FFFF]20"
	else:
		$Panel/Objeto5/Precio5.text = "[center]Buy [color=#FFE600]15 Bullets [color=#FFFFFF]by [color=#00FFFF]20"
func _on_Objeto5_body_exited(body):
	$Panel/Objeto5.modulate.a8 = 100
	$Panel/Objeto5/Precio5.text = "[center][color=#00FFFF]20 (x15)"
	bullets = false


#BUNKER


var key_1 = "_"
var key_2 = "_"
var key_3 = "_"
var key_4 = "_"

var lock = true
var next = 1


func _process(delta):
	
	if next > 5:
		next = 5
	
	$Panel3/Back/Pantalla/Code_1.text = str(key_1)
	$Panel3/Back/Pantalla/Code_2.text = str(key_2)
	$Panel3/Back/Pantalla/Code_3.text = str(key_3)
	$Panel3/Back/Pantalla/Code_4.text = str(key_4)


func _on_1_pressed():
	if next == 1:
		key_1 = 1
	if next == 2:
		key_2 = 1
	if next == 3:
		key_3 = 1
	if next == 4:
		key_4 = 1
	
	next += 1

func _on_2_pressed():

	if next == 1:
		key_1 = 2
	if next == 2:
		key_2 = 2
	if next == 3:
		key_3 = 2
	if next == 4:
		key_4 = 2
	
	next += 1

func _on_3_pressed():
	if next == 1:
		key_1 = 3
	if next == 2:
		key_2 = 3
	if next == 3:
		key_3 = 3
	if next == 4:
		key_4 = 3
	
	next += 1

func _on_4_pressed():
	if next == 1:
		key_1 = 4
	if next == 2:
		key_2 = 4
	if next == 3:
		key_3 = 4
	if next == 4:
		key_4 = 4
	
	next += 1


func _on_5_pressed():
	if next == 1:
		key_1 = 5
	if next == 2:
		key_2 = 5
	if next == 3:
		key_3 = 5
	if next == 4:
		key_4 = 5
	
	next += 1


func _on_6_pressed():
	if next == 1:
		key_1 = 6
	if next == 2:
		key_2 = 6
	if next == 3:
		key_3 = 6
	if next == 4:
		key_4 = 6
	
	next += 1


func _on_7_pressed():
	if next == 1:
		key_1 = 7
	if next == 2:
		key_2 = 7
	if next == 3:
		key_3 = 7
	if next == 4:
		key_4 = 7
	
	next += 1


func _on_8_pressed():
	if next == 1:
		key_1 = 8
	if next == 2:
		key_2 = 8
	if next == 3:
		key_3 = 8
	if next == 4:
		key_4 = 8
	
	next += 1


func _on_9_pressed():
	if next == 1:
		key_1 = 9
	if next == 2:
		key_2 = 9
	if next == 3:
		key_3 = 9
	if next == 4:
		key_4 = 9
	
	next += 1


func _on_0_pressed():
	if next == 1:
		key_1 = 0
	if next == 2:
		key_2 = 0
	if next == 3:
		key_3 = 0
	if next == 4:
		key_4 = 0
	
	next += 1


func _on_10_pressed():
	
	if code_one == true:
		code_1()

	if code_two == true:
		code_2()

	if code_three == true:
		code_3()

	if code_four == true:
		code_4()

	if code_five == true:
		code_5()

	if lock == true:
						next = 1
						$Panel3/Back/Pantalla/Timer.start()
						$Panel3/Back/Pantalla/Code_1.set("theme_override_colors/font_color",Color(1,0,0,1))
						$Panel3/Back/Pantalla/Code_2.set("theme_override_colors/font_color",Color(1,0,0,1))
						$Panel3/Back/Pantalla/Code_3.set("theme_override_colors/font_color",Color(1,0,0,1))
						$Panel3/Back/Pantalla/Code_4.set("theme_override_colors/font_color",Color(1,0,0,1))
						$Panel3/Back/Pantalla/Valid.modulate = Color(1,0,0,1)
						key_1 = "_"
						key_2 = "_"
						key_3 = "_"
						key_4 = "_"
func _on_Timer_timeout():
	$Panel3/Back/Pantalla/Code_1.set("theme_override_colors/font_color",Color(1,0.7,0.2,1))
	$Panel3/Back/Pantalla/Code_2.set("theme_override_colors/font_color",Color(1,0.7,0.2,1))
	$Panel3/Back/Pantalla/Code_3.set("theme_override_colors/font_color",Color(1,0.7,0.2,1))
	$Panel3/Back/Pantalla/Code_4.set("theme_override_colors/font_color",Color(1,0.7,0.2,1))
	$Panel3/Back/Pantalla/Valid.modulate = Color(1,0.7,0.2,1)


func _on_GeoTermicRifle_area_entered(area):
	pass # Replace with function body.


func _on_GeoTermicRifle_body_entered(body):
	geo_rifle = true
	$Panel4/GeoTermicRifle.modulate.a8 = 255
	if SomaConsole.es == true:
		$Panel4/GeoTermicRifle/Precio5.text = "[center]Comprar [color=#FFE600]Rifle Geo-Térmico [color=#FFFFFF]por [color=#00FFFF]1.000"
	else:
		$Panel4/GeoTermicRifle/Precio5.text = "[center]Buy [color=#FFE600]Geo-Thermic Rifle [color=#FFFFFF]by [color=#00FFFF]1.000"


func _on_GeoTermicRifle_body_exited(body):
	$Panel4/GeoTermicRifle.modulate.a8 = 100
	$Panel4/GeoTermicRifle/Precio5.text = "[center][color=#00FFFF]1.000"
	geo_rifle = false


func _on_Dinero_body_entered(body):
	reclamar_gold = true
	$Panel4/Dinero.modulate.a8 = 255
	if monedas == 0:
		if SomaConsole.es == true:
			$Panel4/Dinero/Precio.text = "[center][color=#00FFFF]Reclamar [color=#FFE600]25 Monedas [color=#FFFFFF]"
		else:
			$Panel4/Dinero/Precio.text = "[center][color=#00FFFF]Claim [color=#FFE600]25 Coins [color=#FFFFFF]"

	if monedas == 1:
		if SomaConsole.es == true:
			$Panel4/Dinero/Precio.text = "[center][color=#00FFFF]Reclamar [color=#FFE600]75 Monedas [color=#FFFFFF]"
		else:
			$Panel4/Dinero/Precio.text = "[center][color=#00FFFF]Claim [color=#FFE600]75 Coins [color=#FFFFFF]"

	if monedas == 2:
		if SomaConsole.es == true:
			$Panel4/Dinero/Precio.text = "[center][color=#00FFFF]Reclamar [color=#FFE600]150 Monedas [color=#FFFFFF]"
		else:
			$Panel4/Dinero/Precio.text = "[center][color=#00FFFF]Claim [color=#FFE600]150 Coins [color=#FFFFFF]"

func _on_Dinero_body_exited(body):
	reclamar_gold = false
	$Panel4/Dinero.modulate.a8 = 100
	if monedas == 0:
		$Panel4/Dinero/Precio.text = "[center][color=#FFE600]25"
	if monedas == 1:
		$Panel4/Dinero/Precio.text = "[center][color=#FFE600]75"
	if monedas == 2:
		$Panel4/Dinero/Precio.text = "[center][color=#FFE600]150"
