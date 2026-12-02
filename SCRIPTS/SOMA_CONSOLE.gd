extends Node

@onready var mrcharles1 = preload("res://SPRITES/MR_CHARLES_SOMA_BODY.png")
@onready var mrcharles2 = preload("res://SPRITES/MR_CHARLES_SOMA_BODY2.png")
@onready var mrcharles3 = preload("res://SPRITES/MR_CHARLES_SOMA_BODY3.png")
@onready var mrcharles4 = preload("res://SPRITES/MR_CHARLES_SOMA_BODY4.png")

var player_name = "Mr.Charles"
var name_state = 0

var cutscenes_on = true


var day = 0 
var hour = 12

var player_ids = []
var net_id

var cinema = false

var shop = true
var gun = false
var weapon = false
var boughtBrokenGlass = false
var boughtAxe = false
var boughtGun = false
var boughtShotgun = false
var BoughtMedicine = false
var boughtinyect = false
var boughtjetpack = false
var BoughtGeoRifle = false
var boughtFlashlight = false

var skill = 0

#Skill 0 Vacío
#Skill 1 Doble Salto
#Skill 2 Impulso
#Skill 3 Recargar munición
#Skill 4 Regenerar Vida

var UpgradeBrokenGlass = false
var UpgradeAxe = false
var UpgradeGun = false
var UpgradeShotGun = false


#CUSTOMIZACION 


var male = 1
var skin = 0
var hair = 0



var hat = 0


var shopping = false

var buy_hat00 = true
var buy_hat01 = true
var buy_hat02 = false
var buy_hat03 = true
var buy_hat04 = true
var buy_hat05 = true
var buy_hat06 = true
var buy_hat07 = true
var buy_hat08 = true
var buy_hat09 = true
var buy_hat10 = true
var buy_hat11 = true
var buy_hat12 = true
var buy_hat13 = true
var buy_hat14 = true
var buy_hat15 = true
var buy_hat16 = true
var buy_hat17 = true
var buy_hat18 = true
var buy_hat19 = true
var buy_hat20 = true
var buy_hat21 = true















var hud_ingame = false
var es = true
var cutscenes = false
var ingame = true

var money = 1000
var bullets = 15
var cargador = 4

var episode = 0

var HealthBarOn = false

var chsethead = 0
var chsetbody = 0
var chsetlegs = 0


func _physics_process(delta):
	
	if name_state == 0:
		if es == true:
			if male == 0:
				player_name = "Sr.Charles"
			if male == 1:
				player_name = "Sra.Charles"
		else:
			if male == 0:
				player_name = "Mr.Charles"
			if male == 1:
				player_name = "Mrs.Charles"
	else:
		pass
	if money < 0:
		money = 0
	if money > 2000:
		money = 2000
	

	if bullets < 0:
		bullets = 0
	if cargador <= 0:
		cargador = 0

	if gun == true:
		if boughtGun == true:
			if UpgradeGun == false:
				if bullets >= 10:
					bullets = 10
				if cargador >= 45:
					cargador = 45
			else:
				if bullets >= 15:
					bullets = 15
				if cargador >= 45:
					cargador = 45

		if boughtShotgun == true:
			if UpgradeShotGun == false:
				if bullets >= 6:
					bullets = 6
				if cargador >= 45:
					cargador = 45
			else:
				if bullets >= 10:
					bullets = 10
				if cargador >= 45:
					cargador = 45

		if BoughtGeoRifle == true:
			if bullets >= 100:
				bullets = 100
			if cargador >= 10:
				cargador = 10



	if male > 1:
		male = 0
	if hat > 21:
		hat = 0
	if skin > 5:
		skin = 0
	if hair > 5:
		hair = 0
