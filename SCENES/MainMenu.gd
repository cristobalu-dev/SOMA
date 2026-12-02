extends CanvasLayer

func _ready():
	$ColorRect/Page1/PAGE1_BUTTON1.grab_focus()
	SomaConsole.ingame = false
	$ColorRect/Page3/Animation/MrCharlesBODY/Camera2D.current = true
	$AnimationPlayer.play("In")
	pass
var promo = 0
var campain = 0

func ESPANOL():
	$ColorRect/Page4/PAGE3_BUTTONEXIT2.text = "Regresar"
	$ColorRect/Page4/Node2D/PAGE3_BUTTON4.text = "Ver"
	
	
	$ColorRect/Page3/Vest.text = "Puedes customizar al protagonista presionando en diferentes partes de su cuerpo."
	$ColorRect/Page3/PAGE3_BUTTONEXIT.text = "Regresar"
	
	
	$ColorRect/Page1/Label.text = "Seguimos trabajando en una versión estable de SOMA, Admiramos tu paciencia. Versión de prueba (1.0) - Jugador, mecánicas, input para teléfonos, computadoras y mandos."
	$ColorRect/Page1/PAGE1_BUTTON1.text = "Jugar"
	$ColorRect/Page1/PAGE1_BUTTON2.text = "Configuraciones"
	$ColorRect/Page1/PAGE1_BUTTON3.text = "Tus logros"
	$ColorRect/Page1/PAGE1_BUTTON4.text = "Más juegos"
	$ColorRect/Page1/PAGE1_BUTTON5.text = "Salir del juego"
	
	
	
	$ColorRect/Page2/Blood.text = "Sangre"
	$ColorRect/Page2/Analog2.text = "Derecho"
	$ColorRect/Page2/Analog.text = "Izquierdo"
	$ColorRect/Page2/PAGE2_BUTTON1.text = "Regresar"
	$ColorRect/Page2/Maticas.text = "Cinemáticas"
	$ColorRect/Page2/Cine.text = "Idioma"
func INGLES():
	
	$ColorRect/Page2/Blood.text = "Blood"
	$ColorRect/Page4/PAGE3_BUTTONEXIT2.text = "Back"
	$ColorRect/Page4/Node2D/PAGE3_BUTTON4.text = "Go"

	$ColorRect/Page3/Vest.text = "You can customize the protagonist by pressing on different parts of his body."
	$ColorRect/Page3/PAGE3_BUTTONEXIT.text = "Back"
	
	
	$ColorRect/Page1/Label.text = "We are still working on a stable version of SOMA, We admire your patience. Trial version (1.0) - Player, mechanics, input for phones, computers and controllers."
	$ColorRect/Page1/PAGE1_BUTTON1.text = "Play"
	$ColorRect/Page1/PAGE1_BUTTON2.text = "Settings"
	$ColorRect/Page1/PAGE1_BUTTON3.text = "your achievements"
	$ColorRect/Page1/PAGE1_BUTTON4.text = "More Games"
	$ColorRect/Page1/PAGE1_BUTTON5.text = "Exit game"
	
	
	$ColorRect/Page2/Analog2.text = "Right Input"
	$ColorRect/Page2/Analog.text = "Left Input"
	$ColorRect/Page2/PAGE2_BUTTON1.text = "Back"
	$ColorRect/Page2/Maticas.text = "Cutscenes"
	$ColorRect/Page2/Cine.text = "Lenguage"

func _physics_process(delta):

	

	
	if campain == 0:
		$ColorRect/Page3/Animation/Campain0.frame = 0
		$ColorRect/Page3/Animation/Campain1.frame = 1
		$ColorRect/Page3/Animation/Campain2.frame = 4
		if SomaConsole.es == true:
			$ColorRect/Page3/PAGE3_TEXT2.text = "Épsilon"
			$ColorRect/Page3/PAGE3_TEXT1.text = "La jerarquía, Laboratorio de Incubación Humana"
		else:
			$ColorRect/Page3/PAGE3_TEXT2.text = "Epsilon"
			$ColorRect/Page3/PAGE3_TEXT1.text = "The hierarchy, Human Incubation Laboratory"



	if campain == 1:
		$ColorRect/Page3/Animation/Campain0.frame = 1
		$ColorRect/Page3/Animation/Campain1.frame = 2
		$ColorRect/Page3/Animation/Campain2.frame = 0
		$ColorRect/Page3/PAGE3_TEXT2.text = "Delta"
		if SomaConsole.es == true:
			$ColorRect/Page3/PAGE3_TEXT1.text = "Guerra Civíl, Distopía: El Futuro"
		else:
			$ColorRect/Page3/PAGE3_TEXT1.text = "Civil war, Dystopia: The Future"


	if campain == 2:
		$ColorRect/Page3/Animation/Campain0.frame = 2
		$ColorRect/Page3/Animation/Campain1.frame = 3
		$ColorRect/Page3/Animation/Campain2.frame = 1
		$ColorRect/Page3/PAGE3_TEXT2.text = "Gamma"
		if SomaConsole.es == true:
			$ColorRect/Page3/PAGE3_TEXT1.text = "La caída del hombre, fábrica industrial del Soma"
		else:
			$ColorRect/Page3/PAGE3_TEXT1.text = "The fall of man, Soma industrial factory"

	if campain == 3:
		$ColorRect/Page3/Animation/Campain0.frame = 3
		$ColorRect/Page3/Animation/Campain1.frame = 4
		$ColorRect/Page3/Animation/Campain2.frame = 2
		$ColorRect/Page3/PAGE3_TEXT2.text = "Beta"
		if SomaConsole.es == true:
			$ColorRect/Page3/PAGE3_TEXT1.text = "Rascacielos Blindado, Edificios Altos"
		else:
			$ColorRect/Page3/PAGE3_TEXT1.text = "Armored Skyscraper, Tall buildings"


	if campain == 4:
		$ColorRect/Page3/Animation/Campain0.frame = 4
		$ColorRect/Page3/Animation/Campain1.frame = 0
		$ColorRect/Page3/Animation/Campain2.frame = 3
		if SomaConsole.es == true:
			$ColorRect/Page3/PAGE3_TEXT2.text = "Alfa"
			$ColorRect/Page3/PAGE3_TEXT1.text = "Última Chance, Apocalípsis después de Ford"
		else:
			$ColorRect/Page3/PAGE3_TEXT2.text = "Alpha"
			$ColorRect/Page3/PAGE3_TEXT1.text = "Last Chance, Apocalypse after Ford"

	if campain >4:
		campain = 0
	if campain <0:
		campain = 4
	
	if SomaConsole.es == true:
		ESPANOL()
		$ColorRect/Page2/Cine/Button.text = "Español"
	else:
		INGLES()
		$ColorRect/Page2/Cine/Button.text = "English"
	
	
	
	if SomaConsole.cutscenes == true:
		if SomaConsole.es == true:
			$ColorRect/Page2/Maticas/Button2.text = "Activado"
		else:
			$ColorRect/Page2/Maticas/Button2.text = "On"
	else:
		if SomaConsole.es == true:
			$ColorRect/Page2/Maticas/Button2.text = "Desactivado"
		else:
			$ColorRect/Page2/Maticas/Button2.text = "Off"

func _on_Button_toggled(button_pressed):
	if $ColorRect/Page2/Cine/Button.button_pressed == true:
		SomaConsole.es = true
	else:
		SomaConsole.es = false

func _on_Button2_toggled(button_pressed):
	if $ColorRect/Page2/Maticas/Button2.button_pressed == true:
		SomaConsole.cutscenes = true
	else:
		SomaConsole.cutscenes = false


func _on_PAGE1_BUTTON2_pressed():
	get_tree().change_scene_to_file("res://ID.tscn")
	$ColorRect/Page2/Cine/Button.grab_focus()
	$AnimationPlayer.play("TOUCH")
	$ColorRect/Page1.visible = false
	$ColorRect/Page2.visible = true


func _on_PAGE2_BUTTON1_pressed():
	$ColorRect/Page1/PAGE1_BUTTON2.grab_focus()
	$AnimationPlayer.play("TOUCH")
	$ColorRect/Page1.visible = true
	$ColorRect/Page2.visible = false


func _on_PAGE1_BUTTON5_pressed():
	$Timer.start()
	$AnimationPlayer.play("LEAVE")
	if SomaConsole.es == true:
		$ColorRect3/Label.text = "Sin Señal."
	else:
		$ColorRect3/Label.text = "No Signal."


func _on_PAGE3_BUTTON1_pressed():
	$ColorRect/Page3/Animation/AnimationPlayer.play("In2")
	campain += 1


func _on_PAGE3_BUTTON2_pressed():
	$ColorRect/Page3/Animation/AnimationPlayer.play("In")
	campain -= 1



func _on_PAGE3_BUTTONEXIT_pressed():
	$ColorRect/Page1/PAGE1_BUTTON1.grab_focus()
	$AnimationPlayer.play("TOUCH")
	$ColorRect/Page3.visible = false
	$ColorRect/Page1.visible = true

func _on_PAGE1_BUTTON1_pressed():
	$ColorRect/Page3/PAGE3_BUTTON3.grab_focus()
	$AnimationPlayer.play("TOUCH")
	$ColorRect/Page3.visible = true
	$ColorRect/Page1.visible = false


func _on_PAGE3_BUTTON3_pressed():
	$GAME.start()
	$ColorRect/Page3/Animation/MrCharlesBODY/AnimationTree["parameters/Movement/current"] = 1
	$ColorRect/Page3/Animation/AnimationPlayer.play("Ir")





func _on_PAGE3_BUTTONEXIT2_pressed():
	$ColorRect/Page1/PAGE1_BUTTON4.grab_focus()
	$AnimationPlayer.play("TOUCH")
	$ColorRect/Page4.visible = false
	$ColorRect/Page1.visible = true


func _on_PAGE1_BUTTON4_pressed():
	$ColorRect/Page4/Node2D/Pag5.grab_focus()
	if promo == 0:
		if SomaConsole.es == true:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]Deberías darle un ojo al [color=#FFDD00]universo de LOST[color=#FFFF], tal vez es de tu agrado Y NUNCA LO SUPISTE. En un mundo apocalíptico donde [color=#FFDD00]Sobrevivir  y derramar sangre es lo escencial. [color=#FFFF]Con una historia lineal pero diferente cada vez que lo pruebas. [color=#FFDD00]El juego se sube por capítulos y además es[color=#FFFF] 100% gratuito."
		else:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]You should check out the [color=#FFDD00]LOST universe[color=#FFFF], maybe it's to your liking AND YOU NEVER KNEW IT. In an apocalyptic world where [color=#FFDD00]urvival and bloodshed is essential. [color=#FFFF]With a linear but different story every time you try it. [color=#FFDD00]The game is uploaded by chapters and it [color=#FFFF]is also 100% free."
	if promo == 1:
		if SomaConsole.es == true:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]Tal vez [color=#38F8FF]UP o Universal party [color=#FFFF]sea de tu agrado. Un mundo agradable en el que habitan seres de otro planeta, [color=#38F8FF]con una historia incluida y con [color=#FFFF]grandes cambios temporales! [color=#0D6EFF]Cuenta con un mini pase de batalla 100% gratuito para el jugador[color=#FFFF] y muchos minijuegos más. Universal party aún sigue en una [color=#0D6EFF]temprana fase de desarrollo[color=#FFFF], pero puedes presionar el botón de [color=#38F8FF]ver[color=#38F8FF] para echarle un ojo al progreso. [color=#0D6EFF]te esperamos en la fiesta!"
		else:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]Maybe [color=#38F8FF]UP or Universal party [color=#FFFF]is to your liking. A pleasant world inhabited by beings from another planet, [color=#38F8FF]with a story included and with [color=#FFFF]great temporary changes! [color=#0D6EFF]It has a 100% free mini-battle pass for the player[color=#FFFF] and many more mini-games. Universal party is still in an [color=#0D6EFF]early stage of development,[color=#FFFF], but you can hit the [color=#38F8FF]go button[color=#38F8FF] to keep an eye on the progress. [color=#0D6EFF]We are waiting for you at the party!"
	$AnimationPlayer.play("TOUCH")
	$ColorRect/Page4.visible = true
	$ColorRect/Page1.visible = false


func _on_Pag4_pressed():
	$ColorRect/Page4/Node2D/Pag5.grab_focus()
	$ChangePromo.start()
	promo = 1
	$ColorRect/Page4/AnimationPlayer.play("UP")


func _on_Pag5_pressed():
	$ColorRect/Page4/Node2D/Pag4.grab_focus()
	$ChangePromo.start()
	promo = 0
	$ColorRect/Page4/AnimationPlayer.play("Lost")


func _on_PAGE1_BUTTON3_pressed():
	$AnimationPlayer.play("TOUCH")


func _on_Timer_timeout():
	get_tree().quit()


func _on_RedSocial_timeout():
	OS.shell_open("https://www.youtube.com/channel/UC0VO4EB6M2kzH-_EbIS3-SA")


func _on_PAGE3_BUTTON4_pressed():
	if SomaConsole.es == true:
		$ColorRect3/Label.text = "Redirigiendo, interceptando señal con aliens."
	else:
		$ColorRect3/Label.text = "Redirecting, intercepting signal with aliens."
	$AnimationPlayer.play("LEAVE2")
	$RedSocial.start()


func _on_ChangePromo_timeout():
	if promo == 0:
		if SomaConsole.es == true:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]Deberías darle un ojo al [color=#FFDD00]universo de LOST[color=#FFFF], tal vez es de tu agrado Y NUNCA LO SUPISTE. En un mundo apocalíptico donde [color=#FFDD00]Sobrevivir  y derramar sangre es lo escencial. [color=#FFFF]Con una historia lineal pero diferente cada vez que lo pruebas. [color=#FFDD00]El juego se sube por capítulos y además es[color=#FFFF] 100% gratuito."
		else:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]You should check out the [color=#FFDD00]LOST universe[color=#FFFF], maybe it's to your liking AND YOU NEVER KNEW IT. In an apocalyptic world where [color=#FFDD00]urvival and bloodshed is essential. [color=#FFFF]With a linear but different story every time you try it. [color=#FFDD00]The game is uploaded by chapters and it [color=#FFFF]is also 100% free."
	if promo == 1:
		if SomaConsole.es == true:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]Tal vez [color=#38F8FF]UP o Universal party [color=#FFFF]sea de tu agrado. Un mundo agradable en el que habitan seres de otro planeta, [color=#38F8FF]con una historia incluida y con [color=#FFFF]grandes cambios temporales! [color=#0D6EFF]Cuenta con un mini pase de batalla 100% gratuito para el jugador[color=#FFFF] y muchos minijuegos más. Universal party aún sigue en una [color=#0D6EFF]temprana fase de desarrollo[color=#FFFF], pero puedes presionar el botón de [color=#38F8FF]ver[color=#38F8FF] para echarle un ojo al progreso. [color=#0D6EFF]te esperamos en la fiesta!"
		else:
			$ColorRect/Page4/Node2D/RichTextLabel.text = "[center] [color=#FFFF]Maybe [color=#38F8FF]UP or Universal party [color=#FFFF]is to your liking. A pleasant world inhabited by beings from another planet, [color=#38F8FF]with a story included and with [color=#FFFF]great temporary changes! [color=#0D6EFF]It has a 100% free mini-battle pass for the player[color=#FFFF] and many more mini-games. Universal party is still in an [color=#0D6EFF]early stage of development,[color=#FFFF], but you can hit the [color=#38F8FF]go button[color=#38F8FF] to keep an eye on the progress. [color=#0D6EFF]We are waiting for you at the party!"


func _on_Blood_pressed():
	pass # Replace with function body.


func _on_HeadChange_pressed():
	SomaConsole.chsethead += 1


func _on_BodyChange_pressed():
	SomaConsole.chsetbody += 1

func _on_LegsChange_pressed():
	SomaConsole.chsetlegs += 1


func _on_GAME_timeout():
	get_tree().change_scene_to_file("res://Episodes/EPSILON_MAP.tscn")
