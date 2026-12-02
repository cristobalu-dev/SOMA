extends Node2D

var dialog = 0

var can_continue = false


func _ready():
	SomaConsole.cinema == true

func game():
	get_tree().change_scene_to_file("res://Episodes/EPSILON_MAP.tscn")


func dialog():
	if dialog == 0:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Sarah"
			if SomaConsole.male == 0:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto papá... he estado preparando el pastel para mi cumpleaños."
			if SomaConsole.male == 1:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto mamá... he estado preparando el pastel para mi cumpleaños."
			if SomaConsole.male == 2:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto... he estado preparando el pastel para mi cumpleaños."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Sarah"
			if SomaConsole.male == 0:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto papá... he estado preparando el pastel para mi cumpleaños."
			if SomaConsole.male == 1:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto mamá... he estado preparando el pastel para mi cumpleaños."
			if SomaConsole.male == 2:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto... he estado preparando el pastel para mi cumpleaños."

	if dialog == 1:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Lo sé cariño, estaré ahí antes de las diez. Sabes que tengo mucho trabajo."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Sarah"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto... he estado preparando el pastel para mi cumpleaños."

	if dialog == 2:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text =  str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Además hemos estado teniendo complicaciones con la producción, por eso debo quedarme más tiempo."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text =  str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto... he estado preparando el pastel para mi cumpleaños."

	if dialog == 3:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Sarah"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]La última vez no llegaste a casa en semanas..."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Sarah"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto... he estado preparando el pastel para mi cumpleaños."

	if dialog == 4:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Lo sé... Llegaré dos horas antes si es posible"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto... he estado preparando el pastel para mi cumpleaños."

	if dialog == 5:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = str("[center][center][center]¿"+ SomaConsole.player_name + "?, los archivos que pidió ya están listos.")
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = str("[center][center][center]¿"+ SomaConsole.player_name + "?, los archivos que pidió ya están listos.")

	if dialog == 6:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Bien, debo irme Sarah."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Bien, debo irme Sarah."

	if dialog == 7:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Sarah"
			if SomaConsole.male == 0:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Adiós papá..."
			if SomaConsole.male == 1:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Adiós mamá..."
			if SomaConsole.male == 2:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Adiós..."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Sarah"
			if SomaConsole.male == 0:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto papá... he estado preparando el pastel para mi cumpleaños."
			if SomaConsole.male == 1:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto mamá... he estado preparando el pastel para mi cumpleaños."
			if SomaConsole.male == 2:
				$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Espero vuelvas pronto... he estado preparando el pastel para mi cumpleaños."

	if dialog == 8:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿Y Bien?, ¿cuáles fueron los resultados del SOMA?."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Bien, debo irme Sarah."

	if dialog == 9:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Los resultados han estado rozando el lado negativo. Estamos en nuestro peor momento."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 10:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Mierda... ¿hay alguna anomalía en los sujetos?"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Bien, debo irme Sarah."

	if dialog == 11:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Los menos inteligentes han presentado actividad cerebral peligrosa para nosotros."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 12:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿A qué te refieres con Actividad peligrosa?"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 13:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Ahora mismo, todos los sujetos epsilon dejaron de obedecer órdenes y se volvieron más agresivos."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 14:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Eso es gracias a que tenemos un puto cerdo entre nosotros."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 15:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Ten cuidado con quién te diriges desde ahora."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 16:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Alto ahí, te he estado investigando más de cerca, noté que reemplazaste el SOMA BASE por una sustancia ilegal."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"
	if dialog == 17:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Has estado cometiendo actividad ilegal dentro de nuestras industrias, serás castigado."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 18:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Vete a la mierda. ¿Sabías que acusar a alguien falsamente también es ilegal?"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 2"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 19:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Puto cobarde..."
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 1"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¿"

	if dialog == 20:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¡HEY!"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"

	if dialog == 21:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¡MIERDA!"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Bien, debo irme Sarah."

	if dialog == 22:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¡VIENEN POR NOSOTROS!"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"

	if dialog == 23:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¡Lo lamento mucho!, ¡pero debemos resguardarlos!"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = "Científico 3"
	if dialog == 24:
		if SomaConsole.es == true:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]¡HIJOS DE PUTA!"
		else:
			$CanvasLayer/BORDE2/Node2D/name.text = str(SomaConsole.player_name)
			$CanvasLayer/BORDE2/Node2D/RichTextLabel.text = "[center][center][center]Bien, debo irme Sarah."

func interact():
	if Input.is_action_just_pressed("ui_accept") and can_continue == true:
		if dialog == 0:
			$CUTSCENES.play("CUTSCENE_02")
			$Timer.start()
		if dialog == 1:
			$CUTSCENES.play("CUTSCENE_03")
			$Timer.start()
		if dialog == 2:
			$CUTSCENES.play("CUTSCENE_04")
			$Timer.start()
		if dialog == 3:
			$CUTSCENES.play("CUTSCENE_05")
			$Timer.start()
		if dialog == 4:
			$CUTSCENES.play("CUTSCENE_06")
			$Timer.start()
		if dialog == 5:
			$CUTSCENES.play("CUTSCENE_07")
			$Timer.start()
		if dialog == 6:
			$CUTSCENES.play("CUTSCENE_08")
			$Timer.start()
		if dialog == 7:
			$CUTSCENES.play("CUTSCENE_09")
			$Timer.start()
		if dialog == 8:
			$CUTSCENES.play("CUTSCENE_10")
			$Timer.start()
		if dialog == 9:
			$CUTSCENES.play("CUTSCENE_11")
			$Timer.start()
		if dialog == 10:
			$CUTSCENES.play("CUTSCENE_10")
			$Timer.start()
		if dialog == 11:
			$CUTSCENES.play("CUTSCENE_12")
			$Timer.start()
		if dialog == 12:
			$CUTSCENES.play("CUTSCENE_13")
			$Timer.start()
		if dialog == 13:
			$CUTSCENES.play("CUTSCENE_14")
			$Timer.start()
		if dialog == 14:
			$CUTSCENES.play("CUTSCENE_15")
			$Timer.start()
		if dialog == 15:
			$CUTSCENES.play("CUTSCENE_16")
			$Timer.start()
		if dialog == 16:
			$CUTSCENES.play("CUTSCENE_17")
			$Timer.start()
		if dialog == 17:
			$CUTSCENES.play("CUTSCENE_18")
			$Timer.start()
		if dialog == 18:
			$CUTSCENES.play("CUTSCENE_19")
			$Timer.start()
		if dialog == 19:
			$CUTSCENES.play("CUTSCENE_20")
			$Timer.start()
		if dialog == 20:
			$CUTSCENES.play("CUTSCENE_21")
			$Timer.start()
		if dialog == 21:
			$CUTSCENES.play("CUTSCENE_22")
			$Timer.start()
		if dialog == 22:
			$CUTSCENES.play("CUTSCENE_23")
			$Timer.start()
		if dialog == 23:
			$CUTSCENES.play("CUTSCENE_24")
			$Timer.start()
		if dialog == 24:
			$CUTSCENES.play("CUTSCENE_25")
			$Timer.start()

func _physics_process(delta):
	
	interact()
	dialog()
	if $CanvasLayer/BORDE2/Node2D/RichTextLabel.percent_visible > 0:
		$TALK.visible = true
	else:
		$TALK.visible = false
	if $CanvasLayer/BORDE2/Node2D/RichTextLabel.percent_visible == 1:
		
		$CanvasLayer/BORDE2/Node2D/arrow.visible = true
		can_continue = true
	else:
		$CanvasLayer/BORDE2/Node2D/arrow.visible = false
		can_continue = false


func _on_Timer_timeout():
	dialog += 1
