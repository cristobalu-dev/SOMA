extends Node2D

@onready var player = preload("res://Characters/MrCharlesPLAYER.tscn")

var knife = 0

var armascount = 0
var habilitiescount = 0 
var soportecount = 0
var balascount = 0
var donacionescount = 0

var scroll = 0

var shopping = false

func requiere():
	$ItemShop/ItemShop2/Text/AnimationPlayer.play("Push")

func dialog():
	randomize()
	var dialog = int(randf_range(0,31))
	match dialog:
		0:
			if SomaConsole.es == true:
				$Shop/Label.text = "Tal vez seré un holograma, pero necesito dinero para pagar la renta del mes. [E]"
			else:
				$Shop/Label.text = "Maybe I'll be a hologram, but I need money to pay the rent for the month. [E]"
				
				
		1:
			if SomaConsole.es == true:
				$Shop/Label.text = "¿Qué ocurre? [E]"
			else:
				$Shop/Label.text = "What's up! [E]"
				
				
		2:
			if SomaConsole.es == true:
				$Shop/Label.text = "Los mutantes son cada vez más molestos... [E]"
			else:
				$Shop/Label.text = "Mutants are getting more and more annoying... [E]"
				
				
		3:
			if SomaConsole.es == true:
				$Shop/Label.text = "¡Hey!, ¡corre y acábalos de una vez por todas! [E]"
			else:
				$Shop/Label.text = "Hey, go finish them once and for all! [E]"
				
				
		4:
			if SomaConsole.es == true:
				$Shop/Label.text = "¿En qué día estamos?, dejé de contar cuando la ciudad cayó en pedazos. [E]"
			else:
				$Shop/Label.text = "What day is it? I stopped counting when the city fell to pieces. [E]"
				
				
		5:
			if SomaConsole.male == 0:
				if SomaConsole.es == true:
					$Shop/Label.text = "¡Qué elegante se ve hoy señor! [E]"
				else:
					$Shop/Label.text = "How elegant you look today sir! [E]"
			if SomaConsole.male == 1:
				if SomaConsole.es == true:
					$Shop/Label.text = "¡Qué elegante se ve hoy señorita! [E]"
				else:
					$Shop/Label.text = "How elegant you look today miss! [E]"
				
				
		6:
			if SomaConsole.male == 0:
				if SomaConsole.es == true:
					$Shop/Label.text = "Tenía un hijo muy parecido a ti... su nombre era Sam. [E]"
				else:
					$Shop/Label.text = "He had a son very much like you...his name was Sam. [E]"
			if SomaConsole.male == 1:
				if SomaConsole.es == true:
					$Shop/Label.text = "Tenía una hija muy parecida a ti... su nombre era Zoe. [E]"
				else:
					$Shop/Label.text = "I had a daughter very similar to you... her name was Zoe. [E]"
				
		7:
			if SomaConsole.es == true:
				$Shop/Label.text = "Es peligroso ir solo, toma esto... Espera, nos equivocamos de videojuego, Ja, Ja! [E]"
			else:
				$Shop/Label.text = "It's dangerous to go alone, take this... Wait, we made the wrong game, Ha, Ha! [E]"


		8:
			if SomaConsole.es == true:
				$Shop/Label.text = "Alguna vez has probado este RPG llamado... uhmmm... creo que era... ahh... Nar... ¿Nar and Friends? [E]"
			else:
				$Shop/Label.text = "Have you ever tried this RPG called... uhmm... I think it was... ahh... Nar... Nar and Friends? [E]"

				
		9:
			if SomaConsole.es == true:
				$Shop/Label.text = "Todas las armas te serán útiles para eliminar a tus oponentes, solo que algunas tienen más ventajas que otras. [E]"
			else:
				$Shop/Label.text = "All weapons will be useful to eliminate your opponents, it's just that some have more advantages than others. [E]"

				
		10:
			if SomaConsole.es == true:
				$Shop/Label.text = "Debes ser imponente. Manipular o amenazar a tus enemigos muchas veces te beneficiará. [E]"
			else:
				$Shop/Label.text = "You must be awesome. Manipulating or threatening your enemies will often benefit you. [E]"


		11:
			if SomaConsole.es == true:
				$Shop/Label.text = "Debes ser imponente. Manipular o amenazar a tus enemigos muchas veces te beneficiará. [E]"
			else:
				$Shop/Label.text = "You must be awesome. Manipulating or threatening your enemies will often benefit you. [E]"


		12:
			if SomaConsole.hour == 6 and 7 and 8 and 9 and 10 and 11 and 12 and 13 and 14 and 15 and 16 and 17 and 18 and 19 and 20  and 21 and 22 and 23 and 24:
				if SomaConsole.es == true:
					$Shop/Label.text = "Psst, solo te venderemos cosas ilegales en la madrugada, ahora vete si no quieres que te patee el trasero. [E]"
				else:
					$Shop/Label.text = "Psst, we'll only sell you illegal stuff at dawn, now go if you don't want your ass kicked. [E]"

			if SomaConsole.hour == 0 and 1 and 2 and 3 and 4 and 5:
				if SomaConsole.es == true:
					$Shop/Label.text = "Bien, ¿qué clase de ilegalidad estás buscando? [E]"
				else:
					$Shop/Label.text = "Well, what kind of illegality are you looking for? [E]"

		13:
			if SomaConsole.hour == 6 and 7 and 8 and 9 and 10 and 11 and 12 and 13 and 14 and 15 and 16 and 17 and 18 and 19 and 20  and 21 and 22 and 23 and 24:
				if SomaConsole.es == true:
					$Shop/Label.text = "Buenas, estás en el lugar incorrecto para comprar cosas ilegales... [E]"
				else:
					$Shop/Label.text = "Hello, you are in the wrong place to buy illegal things... [E]"
			if SomaConsole.hour == 0 and 1 and 2 and 3 and 4 and 5:
				if SomaConsole.es == true:
					$Shop/Label.text = "Buenas, estás en el lugar correcto para comprar cosas ilegales... [E]"
				else:
					$Shop/Label.text = "Hello, you are in the wrong place to buy illegal things... [E]"

		14:
			if SomaConsole.es == true:
				$Shop/Label.text = "Te ofrezco una gran variedad de armamento a buen precio y sin compromisos. [E]"
			else:
				$Shop/Label.text = "I offer you a wide variety of weapons at a good price and without compromises. [E]"

		15:
			if SomaConsole.es == true:
				$Shop/Label.text = "¿Qué es lo que estás buscando? [E]"
			else:
				$Shop/Label.text = "What are you looking for? [E]"

		16:
			if SomaConsole.es == true:
				$Shop/Label.text = "Debo llenar el frasco de dinero para irme de vacaciones con mi familia, ¿podrías donarme? [E]"
			else:
				$Shop/Label.text = "I have to fill the jar with money to go on vacation with my family, could you donate? [E]"


		17:
			if SomaConsole.es == true:
				$Shop/Label.text = "Últimamente los ratones son mi única compañía. [E]"
			else:
				$Shop/Label.text = "Mice are my only company lately. [E]"

		18:
			if SomaConsole.hour == 6 and 7 and 8 and 9 and 10 and 11 and 12 and 13 and 14 and 15 and 16 and 17 and 18 and 19 and 20  and 21 and 22 and 23 and 24:
				if SomaConsole.es == true:
					$Shop/Label.text = "Buenas, estás en el lugar incorrecto para comprar cosas ilegales... [E]"
				else:
					$Shop/Label.text = "Hello, you are in the wrong place to buy illegal things... [E]"
			if SomaConsole.hour == 0 and 1 and 2 and 3 and 4 and 5:
				if SomaConsole.es == true:
					$Shop/Label.text = "Buenas, estás en el lugar correcto para comprar cosas ilegales... [E]"
				else:
					$Shop/Label.text = "Hello, you are in the wrong place to buy illegal things... [E]"


		19:
			if SomaConsole.es == true:
				$Shop/Label.text = "Hay un mito que dice que hay un caníbal viviendo en las profundidades. Pero yo no lo sé, no he salido nunca. [E]"
			else:
				$Shop/Label.text = "There is a myth that there is a cannibal living in the depths. But I don't know, it never came out. [E]"

		20:
			if SomaConsole.hour == 0 and 1:
				if SomaConsole.es == true:
					$Shop/Label.text = "Sí, tal vez yo asesiné a todos en este lugar... deberías correr... [E]"
				else:
					$Shop/Label.text = "Yeah, maybe I murdered everyone in this place... you should run... [E]"

		21:
			if SomaConsole.es == true:
				$Shop/Label.text = "¿Por qué sigues preguntando? [E]"
			else:
				$Shop/Label.text = "Why do you keep asking? [E]"

		22:
			if SomaConsole.hat == 7:
				if SomaConsole.es == true:
					$Shop/Label.text = "¿Me estás retando al que parpadea pierde? [E]"
				else:
					$Shop/Label.text = "Are you challenging me who blinks loses? [E]"


		23:
			if SomaConsole.hat == 5:
				if SomaConsole.male == 0:
					if SomaConsole.skin == 0:
						if SomaConsole.es == true:
							$Shop/Label.text = "¡DIOS!, ¿ERES RICK GRIMES? [E]"
						else:
							$Shop/Label.text = "OH MY!, ARE YOU RICK GRIMES? [E]"

		24:
			if SomaConsole.hat == 7:
				if SomaConsole.es == true:
					$Shop/Label.text = "Wow, y yo que pensaba que los Furros se habían extinguido hace siglos. [E]"
				else:
					$Shop/Label.text = "Wow, I thought Furries were extinct centuries ago. [E]"

		25:
			if SomaConsole.hat == 10:
				if SomaConsole.es == true:
					$Shop/Label.text = "¿Eres... el villano de algún juego de Zombis o algo [E]?"
				else:
					$Shop/Label.text = "Are you... the villain of some zombie game or something? [E]"

		26:
			if SomaConsole.hat == 12:
				$Shop/Label.text = "¡It's me, Mario! [E]"

		27:
			if SomaConsole.hat == 1:
				if SomaConsole.male == 0:
					if SomaConsole.es == true:
						$Shop/Label.text = "Amigo, literalmente estaba gratis en la tienda. Cómprate algo con más estilo... [E]"
					else:
						$Shop/Label.text = "Dude, it was literally free in the store. Buy yourself something more stylish... [E]"
				if SomaConsole.male == 1:
					if SomaConsole.es == true:
						$Shop/Label.text = "Amiga, literalmente estaba gratis en la tienda. Cómprate algo con más estilo... [E]"
					else:
						$Shop/Label.text = "Gurl, it was literally free in the store. Buy yourself something more stylish... [E]"

		28:
			if SomaConsole.hat == 2:
				if SomaConsole.male == 0:
					if SomaConsole.es == true:
						$Shop/Label.text = "¡Doctor!, doctor... ¿va a reparar mi corazón que muere por su belleza? [E]"
					else:
						$Shop/Label.text = "Doctor!, doctor... will you repair my heart that dies for your beauty? [E]"
				if SomaConsole.male == 1:
					if SomaConsole.es == true:
						$Shop/Label.text = "¡Doctora!, doctora... ¿va a reparar mi corazón que muere por su belleza? [E]"
					else:
						$Shop/Label.text = "Doctor!, doctor... will you repair my heart that dies for your beauty? [E]"


		29:
				if SomaConsole.es == true:
					$Shop/Label.text = "Quién eres? [E]"
				else:
					$Shop/Label.text = "Who are you? [E]"


		30:
				if SomaConsole.es == true:
					$Shop/Label.text = "Entonces... [E]"
				else:
					$Shop/Label.text = "So... [E]"

		31:
				if SomaConsole.es == true:
					$Shop/Label.text = "A veces mis diálogos se suelen repetir, necesito un mantenimiento. [E]"
				else:
					$Shop/Label.text = "Sometimes my dialogues are repeated, I need maintenance. [E]"

		_:
			if SomaConsole.hour == 6 and 7 and 8 and 9 and 10 and 11:
				if SomaConsole.es == true:
					$Shop/Label.text = "¡Buenos días! [E]"
				else:
					$Shop/Label.text = "Good Morning! [E]"
					
			if SomaConsole.hour == 12 and 13 and 14 and 15 and 16 and 17 and 18 and 19 and 20  and 21 and 22 and 23:
				if SomaConsole.es == true:
					$Shop/Label.text = "¡Buenas tardes! [E]"
				else:
					$Shop/Label.text = "Good afternoon! [E]"
					
			if SomaConsole.hour == 0 and 1 and 2 and 3 and 4 and 5:
				if SomaConsole.es == true:
					$Shop/Label.text = "¡Buenas Noches! [E]"
				else:
					$Shop/Label.text = "Good Evening! [E]"
				
				

	$Panel/DOOR/AnimationPlayer.play("Dialog")

func cinema():
	$MrCharlesPLAYER/MrCharlesBODY/Camera2D.current = false
	$CameraCine.current = true
	$CameraCine2.current = false

func NOcinema():
	$MrCharlesPLAYER/MrCharlesBODY/Camera2D.current = true
	$CameraCine.current = false
	$CameraCine2.current = false

var money = null
var play = false

func shopone():
	SomaConsole.HealthBarOn = true
	SomaConsole.ingame = true
	SomaConsole.hud_ingame = false
	$MrCharlesPLAYER.cinematic = false
	$ItemShop/ItemShop2.visible = false
	$Shop/Camera2D.current = false
	$MrCharlesPLAYER/MrCharlesBODY/Camera2D.current = true

func shoptwo():
	SomaConsole.hud_ingame = true
	$ItemShop/ItemShop2/BotonUno.grab_focus()
	$MrCharlesPLAYER.cinematic = true
	$ItemShop/ItemShop2.visible = true
	$Shop/Camera2D.current = true
	$MrCharlesPLAYER/MrCharlesBODY/Camera2D.current = false


func _ready():
	
	print(SomaConsole.hour)
	
	$Timer.start()
	
	$MrCharlesPLAYER.position.x = -141
	$MrCharlesPLAYER.position.y = 197
	act_one()
	randomize()
	var mon = int(randf_range(0,5))
	match mon:
		0:
			money = 0
		1:
			money = 20
		2:
			money = 6
		3:
			money = 30
		_:
			money = 15
	randomize()
	var anim_bot = int(randf_range(0,3))
	match anim_bot:
		0:
			$Shop/AnimationPlayer.play("idle_1")
		1:
			$Shop/AnimationPlayer.play("idle_2")
		_:
			$Shop/AnimationPlayer.play("idle_3")
	$MrCharlesPLAYER/MrCharlesBODY/Camera2D.current = true
	SomaConsole.ingame = true
	pass

func act_one():
	$ItemShop/ItemShop2.visible = false
	$Path2D/Objects_Animation.play("Elevator")


var shop = false
var glassitem = false
var axeitem = false
var gunitem = false
var flashlightitem = false
var bullets = false

var knife_upgrade = false



func Support():
	$Panel/Objeto4/CollisionShape2D.disabled = true
	$Panel/Objeto4/Precio4.visible = false
func Weapon():
	$ItemShop/Item_Shop/Panel/Object1.disabled = true
	$ItemShop/Item_Shop/Panel/Object2.disabled = true
	$ItemShop/Item_Shop/Panel/Object3.disabled = true
	$ItemShop/Item_Shop/Panel/Object4.disabled = true
	$ItemShop/Item_Shop/Panel/Object8.disabled = true

# warning-ignore:unused_argument
func _physics_process(delta):

	if SomaConsole.es == true:
		$ItemShop/ItemShop2/Text/GridContainer/Control/Label.text = "¡No tienes suficiente dinero!"
	else:
		$ItemShop/ItemShop2/Text/GridContainer/Control/Label.text = "You don't have enough money!"

	if SomaConsole.es == true:
		$ItemShop/ItemShop2/Text/GridContainer/Control2/Label.text = "¡Necesitas un arma primero!"
	else:
		$ItemShop/ItemShop2/Text/GridContainer/Control2/Label.text = "You need a weapon first!"
	
	if scroll == 0:
		if SomaConsole.boughtBrokenGlass == false and SomaConsole.boughtAxe == false and SomaConsole.boughtGun == false and SomaConsole.boughtShotgun == false and SomaConsole.BoughtGeoRifle == false:
			$ItemShop/ItemShop2/BotonUno.disabled = false
		if SomaConsole.boughtBrokenGlass == true and SomaConsole.boughtAxe == false and SomaConsole.boughtGun == false and SomaConsole.boughtShotgun == false and SomaConsole.BoughtGeoRifle == false:
			$ItemShop/ItemShop2/BotonUno.disabled = true
		if SomaConsole.boughtBrokenGlass == false and SomaConsole.boughtAxe == true and SomaConsole.boughtGun == false and SomaConsole.boughtShotgun == false and SomaConsole.BoughtGeoRifle == false:
			$ItemShop/ItemShop2/BotonUno.disabled = true
		if SomaConsole.boughtBrokenGlass == false and SomaConsole.boughtAxe == false and SomaConsole.boughtGun == true and SomaConsole.boughtShotgun == false and SomaConsole.BoughtGeoRifle == false:
			$ItemShop/ItemShop2/BotonUno.disabled = true
		if SomaConsole.boughtBrokenGlass == false and SomaConsole.boughtAxe == false and SomaConsole.boughtGun == false and SomaConsole.boughtShotgun == true and SomaConsole.BoughtGeoRifle == false:
			$ItemShop/ItemShop2/BotonUno.disabled = true
		if SomaConsole.boughtBrokenGlass == false and SomaConsole.boughtAxe == false and SomaConsole.boughtGun == false and SomaConsole.boughtShotgun == false and SomaConsole.BoughtGeoRifle == true:
			$ItemShop/ItemShop2/BotonUno.disabled = true
	
	if scroll == 1:
		if habilitiescount == 0:
			if SomaConsole.skill == 0:
				$ItemShop/ItemShop2/BotonUno.disabled = false
				if SomaConsole.money < 250:
					$ItemShop/ItemShop2/BotonUno.disabled = true
				else:
					$ItemShop/ItemShop2/BotonUno.disabled = false
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = true

		if habilitiescount == 1:
			if SomaConsole.skill == 0:
				$ItemShop/ItemShop2/BotonUno.disabled = false
				if SomaConsole.money < 500:
					$ItemShop/ItemShop2/BotonUno.disabled = true
				else:
					$ItemShop/ItemShop2/BotonUno.disabled = false
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = true

		if habilitiescount == 2:
			if SomaConsole.skill == 0:
				$ItemShop/ItemShop2/BotonUno.disabled = false
				if SomaConsole.money < 600:
					$ItemShop/ItemShop2/BotonUno.disabled = true
				else:
					$ItemShop/ItemShop2/BotonUno.disabled = false
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = true

		if habilitiescount == 3:
			if SomaConsole.skill == 0:
				$ItemShop/ItemShop2/BotonUno.disabled = false
				if SomaConsole.money < 1200:
					$ItemShop/ItemShop2/BotonUno.disabled = true
				else:
					$ItemShop/ItemShop2/BotonUno.disabled = false
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = true
	
	if scroll == 2:
		if soportecount == 0:
			if SomaConsole.boughtFlashlight == true:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false
		if soportecount == 1:
			if SomaConsole.BoughtMedicine == true and SomaConsole.boughtinyect == false:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

		if soportecount == 2:
			if SomaConsole.BoughtMedicine == false and SomaConsole.boughtinyect == true:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

		if soportecount == 3:
			if SomaConsole.boughtjetpack == true:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

	if scroll == 3:
		if balascount == 0:
			if SomaConsole.money < 25:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

		if balascount == 1:
			if SomaConsole.money < 50:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

		if balascount == 2:
			if SomaConsole.money < 100:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false
		if balascount == 3:
			if SomaConsole.money < 200:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

	if scroll == 4:
		if donacionescount == 0:
			if SomaConsole.money < 25:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

		if donacionescount == 1:
			if SomaConsole.money < 50:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false

		if donacionescount == 2:
			if SomaConsole.money < 100:
				$ItemShop/ItemShop2/BotonUno.disabled = true
			else:
				$ItemShop/ItemShop2/BotonUno.disabled = false
	
	if SomaConsole.es == true:
		$Panel/Day.text = ("Día "+str(SomaConsole.day))
	else:
		$Panel/Day.text = ("Day "+str(SomaConsole.day))
	
	if SomaConsole.hour == 0:
		$Panel/Timer.text = "00:00"
	if SomaConsole.hour == 1:
		$Panel/Timer.text = "01:00"
	if SomaConsole.hour == 2:
		$Panel/Timer.text = "02:00"
	if SomaConsole.hour == 3:
		$Panel/Timer.text = "03:00"
	if SomaConsole.hour == 4:
		$Panel/Timer.text = "04:00"
	if SomaConsole.hour == 5:
		$Panel/Timer.text = "05:00"
	if SomaConsole.hour == 6:
		$Panel/Timer.text = "06:00"
	if SomaConsole.hour == 7:
		$Panel/Timer.text = "07:00"
	if SomaConsole.hour == 8:
		$Panel/Timer.text = "08:00"
	if SomaConsole.hour == 9:
		$Panel/Timer.text = "09:00"
	if SomaConsole.hour == 10:
		$Panel/Timer.text = "10:00"
	if SomaConsole.hour == 11:
		$Panel/Timer.text = "11:00"
	if SomaConsole.hour == 12:
		$Panel/Timer.text = "12:00"
	if SomaConsole.hour == 13:
		$Panel/Timer.text = "13:00"
	if SomaConsole.hour == 14:
		$Panel/Timer.text = "14:00"
	if SomaConsole.hour == 15:
		$Panel/Timer.text = "15:00"
	if SomaConsole.hour == 16:
		$Panel/Timer.text = "16:00"
	if SomaConsole.hour == 17:
		$Panel/Timer.text = "17:00"
	if SomaConsole.hour == 18:
		$Panel/Timer.text = "18:00"
	if SomaConsole.hour == 19:
		$Panel/Timer.text = "19:00"
	if SomaConsole.hour == 20:
		$Panel/Timer.text = "20:00"
	if SomaConsole.hour == 21:
		$Panel/Timer.text = "21:00"
	if SomaConsole.hour == 22:
		$Panel/Timer.text = "22:00"
	if SomaConsole.hour == 23:
		$Panel/Timer.text = "23:00"
	
	if SomaConsole.hour > 23:
		SomaConsole.hour = 0
	
	if donacionescount <= 0:
		donacionescount = 0
	if donacionescount >= 2:
		donacionescount = 2

	if balascount <= 0:
		balascount = 0
	if balascount >= 3:
		balascount = 3
	
	if soportecount <= 0:
		soportecount = 0
	if soportecount >= 3:
		soportecount = 3
	
	if habilitiescount <= 0:
		habilitiescount = 0
	if habilitiescount >= 3:
		habilitiescount = 3
	
	if armascount <= 0:
		armascount = 0
	if armascount >= 4:
		armascount = 4
	
	if scroll <= 0:
		scroll = 0
	if scroll >= 4:
		scroll = 4
		
	
	if Input.is_action_just_pressed("UP"):
		if SomaConsole.hud_ingame == true:
			$Select.play()
		scroll -= 1
	if Input.is_action_just_pressed("DOWN"):
		if SomaConsole.hud_ingame == true:
			$Select.play()
		scroll += 1
		
	
	if scroll == 0:
		$ItemShop/ItemShop2/Up.visible = false
		$ItemShop/ItemShop2/Down.visible = true
		if Input.is_action_just_pressed("RIGHT") and shopping == true:
			$Select.play()
			armascount += 1
		if Input.is_action_just_pressed("LEFT") and shopping == true:
			armascount -= 1
			$Select.play()
		if SomaConsole.es == true:
			$ItemShop/ItemShop2/Category.text = "Armas"
		else:
			$ItemShop/ItemShop2/Category.text = "Weapons"
			
		if armascount == 0:
			$ItemShop/ItemShop2/BotonUno/Left.visible = false
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			$ItemShop/ItemShop2/Sprite2D.frame = 2
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Gratis"
				$ItemShop/ItemShop2/BotonUno.text = "Cristal Roto"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Free"
				$ItemShop/ItemShop2/BotonUno.text = " Broken Glass"

				
		if armascount == 1:
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			$ItemShop/ItemShop2/BotonUno/Price.text = "50"
			$ItemShop/ItemShop2/Sprite2D.frame = 0
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Hacha Simple"
			else:
				$ItemShop/ItemShop2/BotonUno.text = "Simple Axe"

		if armascount == 2:
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			$ItemShop/ItemShop2/BotonUno/Price.text = "150"
			$ItemShop/ItemShop2/Sprite2D.frame = 1
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Pistola"
			else:
				$ItemShop/ItemShop2/BotonUno.text = "Gun"

		if armascount == 3:
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			$ItemShop/ItemShop2/BotonUno/Price.text = "250"
			$ItemShop/ItemShop2/Sprite2D.frame = 6
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Escopeta"
			else:
				$ItemShop/ItemShop2/BotonUno.text = "Shotgun"

		if armascount == 4:
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = false
			
			$ItemShop/ItemShop2/BotonUno/Price.text = "1000"
			$ItemShop/ItemShop2/Sprite2D.frame = 12
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Rifle Térmico"
			else:
				$ItemShop/ItemShop2/BotonUno.text = "Geo Rifle"


	if scroll == 1:
		if SomaConsole.es == true:
			$ItemShop/ItemShop2/Category.text = "Habilidades"
		else:
			$ItemShop/ItemShop2/Category.text = "Habilities"
			
		$ItemShop/ItemShop2/Up.visible = true
		$ItemShop/ItemShop2/Down.visible = true
		if Input.is_action_just_pressed("RIGHT") and shopping == true:
			habilitiescount += 1
			$Select.play()
		if Input.is_action_just_pressed("LEFT") and shopping == true:
			habilitiescount -= 1
			$Select.play()
			
			
		if habilitiescount == 0:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = false
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 16
			$ItemShop/ItemShop2/BotonUno/Price.text = "250"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Doble Salto"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Double Jump"

		if habilitiescount == 1:
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 17
			$ItemShop/ItemShop2/BotonUno/Price.text = "500"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Impulso Horizontal"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Dash"

		if habilitiescount == 2:
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			$ItemShop/ItemShop2/Sprite2D.frame = 18
			$ItemShop/ItemShop2/BotonUno/Price.text = "600"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Munición Gradual"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Power 1"

		if habilitiescount == 3:

			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = false
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 19
			$ItemShop/ItemShop2/BotonUno/Price.text = "1200"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Regeneras Vida"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Power 1"

	if scroll == 2:
		if SomaConsole.es == true:
			$ItemShop/ItemShop2/Category.text = "Soporte"
		else:
			$ItemShop/ItemShop2/Category.text = "Support"
			
		$ItemShop/ItemShop2/Up.visible = true
		$ItemShop/ItemShop2/Down.visible = true
		if Input.is_action_just_pressed("RIGHT") and shopping == true:
			soportecount += 1
			$Select.play()
		if Input.is_action_just_pressed("LEFT") and shopping == true:
			soportecount -= 1
			$Select.play()
			
			
		if soportecount == 0:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = false
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 3
			$ItemShop/ItemShop2/BotonUno/Price.text = "25"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Linterna"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Flashlight"


		if soportecount == 1:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 4
			$ItemShop/ItemShop2/BotonUno/Price.text = "50"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "SOMA"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "SOMA"

		if soportecount == 2:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 7
			$ItemShop/ItemShop2/BotonUno/Price.text = "100"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Inyección"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Inyection"

		if soportecount == 3:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = false
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 7
			$ItemShop/ItemShop2/BotonUno/Price.text = "500"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "JetPack"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "JetPack"


	if scroll == 3:

		if SomaConsole.es == true:
			$ItemShop/ItemShop2/Category.text = "Balas"
		else:
			$ItemShop/ItemShop2/Category.text = "Bullets"
			
		$ItemShop/ItemShop2/Up.visible = true
		$ItemShop/ItemShop2/Down.visible = true
		if Input.is_action_just_pressed("RIGHT") and shopping == true:
			balascount += 1
			$Select.play()
		if Input.is_action_just_pressed("LEFT") and shopping == true:
			balascount -= 1
			$Select.play()
			
			
		if balascount == 0:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = false
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 5
			$ItemShop/ItemShop2/BotonUno/Price.text = "25"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Balas (x10)"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Bullets (x10)"

		if balascount == 1:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 20
			$ItemShop/ItemShop2/BotonUno/Price.text = "50"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Balas (x25)"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Bullets (x25)"

		if balascount == 2:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 21
			$ItemShop/ItemShop2/BotonUno/Price.text = "100"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Balas (x50)"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Bullets (x50)"


		if balascount == 3:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 22
			$ItemShop/ItemShop2/BotonUno/Price.text = "200"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Balas (x100)"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Bullets (x100)"

	if scroll == 4:
		if SomaConsole.es == true:
			$ItemShop/ItemShop2/Category.text = "Donaciones"
		else:
			$ItemShop/ItemShop2/Category.text = "Donations"
			
		$ItemShop/ItemShop2/Up.visible = true
		$ItemShop/ItemShop2/Down.visible = false
		if Input.is_action_just_pressed("RIGHT") and shopping == true:
			donacionescount += 1
			$Select.play()
		if Input.is_action_just_pressed("LEFT") and shopping == true:
			donacionescount -= 1
			$Select.play()
			
			
		if donacionescount == 0:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = false
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 13
			$ItemShop/ItemShop2/BotonUno/Price.text = "25"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Donar"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Donate"

		if donacionescount == 1:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = true
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 14
			$ItemShop/ItemShop2/BotonUno/Price.text = "50"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Donar"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Donate"

		if donacionescount == 2:
			
			$ItemShop/ItemShop2/BotonUno/Left.visible = true
			$ItemShop/ItemShop2/BotonUno/Right.visible = false
			
			
			$ItemShop/ItemShop2/Sprite2D.frame = 15
			$ItemShop/ItemShop2/BotonUno/Price.text = "100"
			if SomaConsole.es == true:
				$ItemShop/ItemShop2/BotonUno.text = "Donar"
			else:
				$ItemShop/ItemShop2/BotonUno/Price.text = "Donate"


	
	$ItemShop/ItemShop2/Saldo.text = str(SomaConsole.money)
	
	$Shop/Money/ProgressBar.value = money
	
	if $MrCharlesPLAYER.position.x < $".".position.x:
		$Shop/Shopper.scale.x = -1
	if $MrCharlesPLAYER.position.x > $".".position.x:
		$Shop/Shopper.scale.x = 1

	if SomaConsole.episode == -1:
		$ItemShop/Node2D/Title.text = "Test Scene"
		$Path2D/PathFollow2D/Elevador/Mapa.text = "Test Scene"
		if SomaConsole.es == true:
			$ItemShop/Node2D/Title2.text = "Test Scene"
		else:
			$ItemShop/Node2D/Title2.text = "Test Scene"

	if SomaConsole.episode == 0:
		$ItemShop/Node2D/Title.text = "EPSILON"
		$Path2D/PathFollow2D/Elevador/Mapa.text = "EPSILON"
		if SomaConsole.es == true:
			$ItemShop/Node2D/Title2.text = "La jerarquía, Laboratorio de Incubación Humana"
		else:
			$ItemShop/Node2D/Title2.text = "The hierarchy, Human Incubation Laboratory"
	if SomaConsole.episode == 1:
		$ItemShop/Node2D/Title.text = "DELTA"
		$Path2D/PathFollow2D/Elevador/Mapa.text = "DELTA"
		if SomaConsole.es == true:
			$ItemShop/Node2D/Title2.text = "Guerra Civíl, Distopía: El Futuro"
		else:
			$ItemShop/Node2D/Title2.text = "Civil war, Dystopia: The Future"
	if SomaConsole.episode == 2:
		$ItemShop/Node2D/Title.text = "GAMMA"
		$Path2D/PathFollow2D/Elevador/Mapa.text = "GAMMA"
		if SomaConsole.es == true:
			$ItemShop/Node2D/Title2.text = "La caída del hombre, fábrica industrial del Soma"
		else:
			$ItemShop/Node2D/Title2.text = "The fall of man, Soma industrial factory"
	if SomaConsole.episode == 3:
		$ItemShop/Node2D/Title.text = "BETA"
		$Path2D/PathFollow2D/Elevador/Mapa.text = "BETA"
		if SomaConsole.es == true:
			$ItemShop/Node2D/Title2.text = "Rascacielos Blindado, Edificios Altos"
		else:
			$ItemShop/Node2D/Title2.text = "Armored Skyscraper, Tall buildings"
	if SomaConsole.episode == 4:
		if SomaConsole.es == true:
			$ItemShop/Node2D/Title.text = "ALFA"
			$Path2D/PathFollow2D/Elevador/Mapa.text = "ALFA"
			$ItemShop/Node2D/Title2.text = "Última Chance, Apocalípsis después de Ford"
		else:
			$ItemShop/Node2D/Title.text = "ALPHA"
			$Path2D/PathFollow2D/Elevador/Mapa.text = "ALPHA"
			$ItemShop/Node2D/Title2.text = "Last Chance, Apocalypse after Ford"


func _input(event):
	
	if Input.is_action_just_pressed("ESCAPE"):
		get_tree().change_scene_to_file("res://SCENES/MainMenu2.tscn")
	
	if Input.is_action_just_pressed("INTERACT") and play == true:
			$Panel/DOOR/AnimationPlayer.play("EXIT")

	if Input.is_action_just_pressed("INTERACT") and shop == true:
			$MrCharlesPLAYER.aim = false
			shopping = true
			dialog()
			$ItemShop/ItemShop2.visible = true
			$MrCharlesPLAYER.cinematic = true
	
	if Input.is_action_just_pressed("INTERACT") and shop == true:
		shoptwo()
		$MrCharlesPLAYER.position.x = -20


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





func _on_ShopCollison_body_entered(body):
	shop = true
	$Shop/Label.visible = true


func _on_ShopCollison_body_exited(body):
	shop = false
	$Shop/Label.visible = false



func _on_Cerrar_pressed():
	shopone()
	$ItemShop/ItemShop2.visible = false
	$MrCharlesPLAYER.cinematic = false


func _on_Object3_pressed():
	if SomaConsole.money < 150:
		requiere()
		$ItemShop/ItemShop2/Text/GridContainer/Control2.visible = true
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 150:
		Weapon()
		$Shop/Shopper/Buy.play()
		SomaConsole.gun = true
		SomaConsole.money -= 150
		SomaConsole.boughtGun = true
		$ItemShop/Item_Shop/Panel/Object3.visible = false
		$ItemShop/Item_Shop/Panel/Upgrade3.visible = true


func _on_Area2D_mouse_entered():
	if Input.is_action_just_pressed("CLICKDER") and SomaConsole.gun == true:
		$Shop/Label.text = "No me dispares!"


func _on_Area2D_mouse_exited():
	pass # Replace with function body.


func _on_Donar_pressed():
	if SomaConsole.money > 0:
		$Shop/Shopper/Buy.play()
		SomaConsole.money -= 10
		money += 3


func _on_Object1_pressed():
		if SomaConsole.money < 0:
			$Shop/Shopper/NoMoney.play()
			requiere()
			$ItemShop/ItemShop2/Text/GridContainer/Control2.visible = true
		if SomaConsole.money > 0 and SomaConsole.boughtBrokenGlass == false:
			if SomaConsole.boughtBrokenGlass == false and SomaConsole.UpgradeBrokenGlass == false:
				Weapon()
				$Shop/Shopper/Buy.play()
				$ItemShop/Item_Shop/Panel/Object5.disabled = true
				$ItemShop/Item_Shop/Panel/Upgrade1.grab_focus()
				SomaConsole.money -= 0
				$ItemShop/Item_Shop/Panel/Upgrade1.visible = true
				$ItemShop/Item_Shop/Panel/Object1.visible = false
				knife_upgrade = true
				SomaConsole.boughtBrokenGlass = true


func _on_Upgrade1_pressed():
	if SomaConsole.money < 25:
		requiere()
		$ItemShop/ItemShop2/Text/GridContainer/Control2.visible = true
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 25 and SomaConsole.boughtBrokenGlass == true and knife_upgrade == true:
		if SomaConsole.boughtBrokenGlass == true and knife_upgrade == true:
			$ItemShop/Item_Shop/Panel/Upgrade1.disabled = true
			Weapon()
			$Shop/Shopper/Upgrade.play()
			$Shop/Shopper/Buy.play()
			SomaConsole.money -= 25
			SomaConsole.UpgradeBrokenGlass = true
			$ItemShop/Item_Shop/Panel/Cerrar.grab_focus()
			money += 5


func _on_Object2_pressed():
	if SomaConsole.money < 50:
		requiere()
		$ItemShop/ItemShop2/Text/GridContainer/Control2.visible = true
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 50:
		$Shop/Shopper/Buy.play()
		money += 10
		Weapon()
		SomaConsole.money -= 50
		SomaConsole.boughtAxe = true
		$ItemShop/Item_Shop/Panel/Object2.visible = false
		$ItemShop/Item_Shop/Panel/Upgrade2.visible = true


func _on_Upgrade2_pressed():
	if SomaConsole.money < 75:
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 75 and SomaConsole.boughtAxe == true:
		if SomaConsole.boughtAxe == true:
			$Shop/Shopper/Buy.play()
			$Shop/Shopper/Upgrade.play()
			money += 12
			$ItemShop/Item_Shop/Panel/Upgrade1.disabled = true
			Weapon()
			SomaConsole.money -= 75
			SomaConsole.UpgradeAxe = true
			$ItemShop/Item_Shop/Panel/Cerrar.grab_focus()


func _on_Upgrade3_pressed():
	if SomaConsole.money < 75:
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 75 and SomaConsole.boughtGun == true:
		if SomaConsole.boughtGun == true:
			$Shop/Shopper/Buy.play()
			$Shop/Shopper/Upgrade.play()
			money += 12
			$ItemShop/Item_Shop/Panel/Upgrade3.disabled = true
			Weapon()
			SomaConsole.money -= 75
			SomaConsole.UpgradeGun = true
			$ItemShop/Item_Shop/Panel/Cerrar.grab_focus()


func _on_Object4_pressed():
	if SomaConsole.money < 250:
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 250:
		$Shop/Shopper/Buy.play()
		money += 30
		SomaConsole.gun = true
		Weapon()
		SomaConsole.money -= 250
		SomaConsole.boughtShotgun = true
		$ItemShop/Item_Shop/Panel/Object4.visible = false
		$ItemShop/Item_Shop/Panel/Upgrade4.visible = true


func _on_Upgrade4_pressed():
	if SomaConsole.money < 100:
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 100 and SomaConsole.boughtShotgun == true:
		if SomaConsole.boughtShotgun == true:
			$Shop/Shopper/Buy.play()
			$Shop/Shopper/Upgrade.play()
			money += 20
			$ItemShop/Item_Shop/Panel/Upgrade4.disabled = true
			Weapon()
			SomaConsole.money -= 100
			SomaConsole.UpgradeShotGun = true
			$ItemShop/Item_Shop/Panel/Cerrar.grab_focus()


func _on_Object8_pressed():
	if SomaConsole.money < 425:
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 425:
		$Shop/Shopper/Buy.play()
		money += 1
		SomaConsole.gun = true
		Weapon()
		SomaConsole.money -= 425
		SomaConsole.BoughtGeoRifle = true
		$MrCharlesPLAYER/GeoGun.start()
		$ItemShop/Item_Shop/Panel/Cerrar.grab_focus()


func _on_Object5_pressed():
	if SomaConsole.money < 25:
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 25:
		if SomaConsole.boughtGun == true:
			if SomaConsole.bullets < 35:
				SomaConsole.money -= 25
				SomaConsole.bullets += 35
				$Shop/Shopper/Buy.play()
			else:
				$Shop/Shopper/NoMoney.play()
		if SomaConsole.boughtShotgun == true:
			if SomaConsole.bullets < 40:
				SomaConsole.money -= 25
				SomaConsole.bullets += 40
				$Shop/Shopper/Buy.play()
			else:
				$Shop/Shopper/NoMoney.play()
		if SomaConsole.BoughtGeoRifle == true:
			if SomaConsole.bullets < 100:
				SomaConsole.money -= 25
				SomaConsole.bullets += 100
				$Shop/Shopper/Buy.play()
			else:
				$Shop/Shopper/NoMoney.play()



func _on_Object6_pressed():
	if SomaConsole.money < 25:
		$Shop/Shopper/NoMoney.play()
	if SomaConsole.money > 25:
		SomaConsole.money -= 25
		$Shop/Shopper/Buy.play()
		SomaConsole.boughtFlashlight = true


func _on_Area2D_body_entered(body):
	play = true
	$Panel/DOOR/continuar.visible = true

func _on_Area2D_body_exited(body):
	play = false
	$Panel/DOOR/continuar.visible = false


func _on_BotonUno_pressed():
	if scroll == 0:
		if armascount == 0:
				if SomaConsole.boughtBrokenGlass == false and SomaConsole.UpgradeBrokenGlass == false:
					if SomaConsole.money < 0:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 0:
						$Shop/Shopper/Buy.play()
						Weapon()
						money += 0
						SomaConsole.boughtBrokenGlass = true

		if armascount == 1:
				if SomaConsole.boughtAxe == false and SomaConsole.UpgradeAxe == false:
					if SomaConsole.money < 50:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 50:
						SomaConsole.money -= 50
						$Shop/Shopper/Buy.play()
						Weapon()
						money += 3
						SomaConsole.boughtAxe = true

		if armascount == 2:
				if SomaConsole.boughtGun == false and SomaConsole.UpgradeGun == false:
					if SomaConsole.money < 150:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 150:
						SomaConsole.money -= 150
						$Shop/Shopper/Buy.play()
						Weapon()
						money += 3
						SomaConsole.boughtGun = true
						SomaConsole.gun = true

		if armascount == 3:
				if SomaConsole.boughtShotgun == false and SomaConsole.UpgradeShotGun == false:
					if SomaConsole.money < 250:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 250:
						SomaConsole.money -= 250
						$Shop/Shopper/Buy.play()
						Weapon()
						money += 3
						SomaConsole.boughtShotgun = true
						SomaConsole.gun = true

		if armascount == 4:
				if SomaConsole.BoughtGeoRifle == false:
					if SomaConsole.money < 1000:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 1000:
						SomaConsole.money -= 1000
						$Shop/Shopper/Buy.play()
						Weapon()
						money += 3
						SomaConsole.bullets += 100
						SomaConsole.BoughtGeoRifle = true
						SomaConsole.gun = true
						

	if scroll == 1:
		if habilitiescount == 0:
				if SomaConsole.skill == 0:
					if SomaConsole.money < 250:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 250:
						SomaConsole.money -= 250
						$Shop/Shopper/Buy.play()
						SomaConsole.skill = 1
		if habilitiescount == 1:
				if SomaConsole.skill == 0:
					if SomaConsole.money < 500:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 500:
						SomaConsole.money -= 500
						$Shop/Shopper/Buy.play()
						SomaConsole.skill = 2
		if habilitiescount == 2:
				if SomaConsole.skill == 0:
					if SomaConsole.money < 600:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 600:
						SomaConsole.money -= 600
						$Shop/Shopper/Buy.play()
						SomaConsole.skill = 3
		if habilitiescount == 3:
				if SomaConsole.skill == 0:
					if SomaConsole.money < 1200:
						requiere()
						$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
						$Shop/Shopper/NoMoney.play()
					if SomaConsole.money >= 1200:
						SomaConsole.money -= 1200
						$Shop/Shopper/Buy.play()
						SomaConsole.skill = 4

	if scroll == 2:
		if soportecount == 0:
			if SomaConsole.money < 25:
				requiere()
				$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
				$Shop/Shopper/NoMoney.play()
			if SomaConsole.money >= 25:
				$Shop/Shopper/Buy.play()
				SomaConsole.money -= 25
				SomaConsole.boughtFlashlight = true


	if scroll == 3:
		if balascount == 0:
			if SomaConsole.gun == true:
				if SomaConsole.money < 25:
					requiere()
					$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
					$Shop/Shopper/NoMoney.play()
				if SomaConsole.money >= 25:
					$Shop/Shopper/Buy.play()
					SomaConsole.money -= 25
					SomaConsole.bullets += 10
			else:
				requiere()
				$ItemShop/ItemShop2/Text/GridContainer/Control2.visible = true
				$Shop/Shopper/NoMoney.play()

		if balascount == 1:
			if SomaConsole.gun == true:
				if SomaConsole.money < 50:
					requiere()
					$ItemShop/ItemShop2/Text/GridContainer/Control.visible = true
					$Shop/Shopper/NoMoney.play()
				if SomaConsole.money >= 50:
					$Shop/Shopper/Buy.play()
					SomaConsole.money -= 50
					SomaConsole.bullets += 25
			else:
				requiere()
				$ItemShop/ItemShop2/Text/GridContainer/Control2.visible = true
				$Shop/Shopper/NoMoney.play()

		if balascount == 2:
			if SomaConsole.gun == true:
				if SomaConsole.money < 100:
					$Shop/Shopper/NoMoney.play()
				if SomaConsole.money >= 100:
					$Shop/Shopper/Buy.play()
					SomaConsole.money -= 100
					SomaConsole.bullets += 50
			else:
				$Shop/Shopper/NoMoney.play()

		if balascount == 3:
			if SomaConsole.gun == true:
				if SomaConsole.money < 200:
					$Shop/Shopper/NoMoney.play()
				if SomaConsole.money >= 200:
					$Shop/Shopper/Buy.play()
					SomaConsole.money -= 200
					SomaConsole.bullets += 100
			else:
				$Shop/Shopper/NoMoney.play()


	if scroll == 4:
		if $Shop/Money/ProgressBar.value <= 250: 
			if donacionescount == 0:
				if SomaConsole.money < 25:
					$Shop/Shopper/NoMoney.play()
				if SomaConsole.money >= 25:
					$Shop/Shopper/Buy.play()
					SomaConsole.money -= 25
					money += 10

			if donacionescount == 1:
				if SomaConsole.money < 50:
					$Shop/Shopper/NoMoney.play()
				if SomaConsole.money >= 50:
					$Shop/Shopper/Buy.play()
					SomaConsole.money -= 50
					money += 15

			if donacionescount == 2:
				if SomaConsole.money < 100:
					$Shop/Shopper/NoMoney.play()
				if SomaConsole.money >= 100:
					$Shop/Shopper/Buy.play()
					SomaConsole.money -= 100
					money += 20
		else:
			$Shop/Shopper/NoMoney.play()


func _on_Close_pressed():
	shopping = false
	shopone()
	$MrCharlesPLAYER.cinematic = false
	$ItemShop/ItemShop2.visible = false


func _on_Timer_timeout():
	$Timer.start()
	SomaConsole.hour += 1


func _on_DayTime_timeout():
	$DayTime.start()
	SomaConsole.day += 1
