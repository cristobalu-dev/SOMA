extends CanvasLayer

var malecount = 0
var skincount = 0
var hatcount = 0
var haircount = 0
var customecount = 0

func _ready():
	$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesBODY/Camera2D.current = false

func _physics_process(delta):
	
	
	
	$Node2D/Node2D/Node2D/ColorRect/Page3Game/SWITCH_BUTTON.config = SomaConsole.cutscenes_on
	if $Node2D/Node2D/Node2D/ColorRect/Page3Game/SWITCH_BUTTON.on == true:
		SomaConsole.cutscenes_on = true
	else:
		SomaConsole.cutscenes_on = false
	
	
	if $Node2D/Node2D/Node2D/ColorRect/Page1/LineEdit.text == "":
		SomaConsole.name_state = 0
	else:
		SomaConsole.name_state = 1
	
	
	if customecount == 0:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position1.modulate.a8 = 255
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position2.modulate.a8 = 100
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position3.modulate.a8 = 50
		
		
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Right.disabled = false
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Left.disabled = true
		if SomaConsole.es == true:
			$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl.text = "Rasgos Básicos"
		else:
			$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl.text = "Features"
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11.visible = true
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag12.visible = false
		
	if customecount == 1:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position1.modulate.a8 = 100
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position2.modulate.a8 = 255
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position3.modulate.a8 = 100
		
		
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Right.disabled = false
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Left.disabled = false
		if SomaConsole.es == true:
			$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl.text = "Sombreros y Peinados"
		else:
			$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl.text = "Hats and Hairstyles"
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11.visible = false
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag12.visible = true
	if customecount == 2:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position1.modulate.a8 = 50
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position2.modulate.a8 = 100
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Position3.modulate.a8 = 255
		
		
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Right.disabled = true
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl/Left.disabled = false
		if SomaConsole.es == true:
			$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl.text = "Atuendos"
		else:
			$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pipip/Titl.text = "Clothes"
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11.visible = false
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag12.visible = false
	
	
	if customecount >= 2:
		customecount = 2
	if customecount <= 0:
		customecount = 0
	
	if SomaConsole.shopping == true:
		if customecount == 1:
			if SomaConsole.hat == 0:
				if SomaConsole.buy_hat00== true:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = false
				else:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = true


			if SomaConsole.hat == 1:
				if SomaConsole.buy_hat01 == true:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = false
				else:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = true
				
				
			if SomaConsole.hat == 2:
				if SomaConsole.buy_hat02 == true:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = false
				else:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = true
				
				
			if SomaConsole.hat == 3:
				if SomaConsole.buy_hat03 == true:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = false
				else:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = true
				
				
			if SomaConsole.hat == 4:
				if SomaConsole.buy_hat04 == true:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = false
				else:
					$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = true
				
		else:
			$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1.visible = false
			
	
	
	
	$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Comprar1/Sueldo.text = ("Tienes  "+str(SomaConsole.money)+"  créditos.")
	
	
	if SomaConsole.male == 0:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON7/Sprite2D.frame = 26
	if SomaConsole.male == 1:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON7/Sprite2D.frame = 25


	if SomaConsole.skin == 0:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON8/Sprite2D.frame = 19
	if SomaConsole.skin == 1:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON8/Sprite2D.frame = 20
	if SomaConsole.skin == 2:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON8/Sprite2D.frame = 21
	if SomaConsole.skin == 3:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON8/Sprite2D.frame = 22
	if SomaConsole.skin == 4:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON8/Sprite2D.frame = 23
	if SomaConsole.skin == 5:
		$Node2D/Node2D/Node2D/ColorRect/Page2Vestr/Pag11/PAGE2_BUTTON8/Sprite2D.frame = 24



func _on_PAGE2_BUTTON7_pressed():
	SomaConsole.male += 1


func _on_PAGE2_BUTTON8_pressed():
	SomaConsole.skin += 1


func _on_PAGE1_BUTTON6_pressed():
	SomaConsole.ingame = true
	if customecount == 0:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("FULLBODY")
	if customecount == 1:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("HEAD")
	if customecount == 2:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("CLOTHES")
	$Node2D/Node2D/Node2D/ColorRect/Page2Vestr.visible = true
	$Node2D/Node2D/Node2D/ColorRect/Page1.visible = false
	
	SomaConsole.shopping = true


func _on_PAGE1_BUTTON7_pressed():
	SomaConsole.ingame = false
	$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("FULLBODY")
	$Node2D/Node2D/Node2D/ColorRect/Page2Vestr.visible = false
	$Node2D/Node2D/Node2D/ColorRect/Page1.visible = true
	SomaConsole.shopping = false


func _on_PAGE2_BUTTON9_pressed():
	SomaConsole.hat += 1


func _on_PAGE1_BUTTON1_pressed():
	$Node2D/Node2D/Node2D/ColorRect/Page2Vestr.visible = false
	$Node2D/Node2D/Node2D/ColorRect/Page1.visible = false
	$Node2D/Node2D/Node2D/ColorRect/Page3Game.visible = true
	#if SomaConsole.cutscenes_on == true:
	#	get_tree().change_scene("res://Episodes/CUTSCENES.tscn")
#	else:
#		get_tree().change_scene("res://Episodes/GAMMA_MAP.tscn")


func _on_PAGE2_BUTTON10_pressed():
	SomaConsole.hair += 1


func _on_Left_pressed():
	customecount -= 1
	if customecount == 0:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("FULLBODY")
	if customecount == 1:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("HEAD")
	if customecount == 2:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("CLOTHES")
	$Node2D/Node2D/AnimationEffects.play("TOUCH")


func _on_Right_pressed():
	customecount += 1
	if customecount == 0:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("FULLBODY")
	if customecount == 1:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("HEAD")
	if customecount == 2:
		$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("CLOTHES")
	$Node2D/Node2D/AnimationEffects.play("TOUCH")


func _on_PAGE1_BUTTON5_pressed():
	get_tree().quit()


func _on_LineEdit_text_changed(new_text):
		pass # Replace with function body.


func _on_LineEdit_text_entered(new_text):
	SomaConsole.name_state = 1


func _on_PAGE1_BUTTON9_pressed():
	pass # Replace with function body.


func _on_PAGE3_BUTTON1_pressed():
	SomaConsole.ingame = false
	$Node2D/Node2D/Node2D/ColorRect/Background/MrCharlesAnimation.play("FULLBODY")
	$Node2D/Node2D/Node2D/ColorRect/Page2Vestr.visible = false
	$Node2D/Node2D/Node2D/ColorRect/Page1.visible = true
	$Node2D/Node2D/Node2D/ColorRect/Page3Game.visible = false
	SomaConsole.shopping = false
