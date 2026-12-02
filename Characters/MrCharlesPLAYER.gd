extends CharacterBody2D


@onready var animationtree = $MrCharlesBODY/AnimationTree
@export var cinematic = false

var poder_disparar = true

var recargar = false

var slow = false
var running = false

var reloading = false

var aim = false
var movement = false
var speed = 50
var acc = 2
var vector = Vector2()
var attack = false
var on_ground = false
var flip_aiming = true


var pared = false

@export var  gravedad = 110
@export var  jump = -80


func reload():
	if SomaConsole.cargador >= 0:
		if SomaConsole.gun == true:
			if SomaHealth.get_node("Aiming").reload > 100:
				if SomaConsole.boughtGun == true:
					if SomaConsole.UpgradeGun == false:
						if SomaConsole.bullets < 10:
							SomaConsole.bullets += 10
							SomaConsole.cargador -= 1
					else:
						if SomaConsole.bullets < 15:
							SomaConsole.bullets += 15
							SomaConsole.cargador -= 1

				if SomaConsole.boughtShotgun == true:
					if SomaConsole.UpgradeShotGun == false:
						if SomaConsole.bullets < 2:
							SomaConsole.bullets += 2
							SomaConsole.cargador -= 1
					else:
						if SomaConsole.bullets < 4:
							SomaConsole.bullets += 4
							SomaConsole.cargador -= 1

				if SomaConsole.BoughtGeoRifle == true:
						if SomaConsole.bullets < 100:
							SomaConsole.bullets += 100
							SomaConsole.cargador -= 1



func dash():
	pass

func broken_glass_item():
	$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
	if SomaConsole.boughtBrokenGlass == true and SomaConsole.UpgradeBrokenGlass == false:
		$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = false
		$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 2
	if SomaConsole.boughtBrokenGlass == true and SomaConsole.UpgradeBrokenGlass == true:
		$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = false
		$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 8

func axe_item():
		if SomaConsole.boughtAxe == true and SomaConsole.UpgradeAxe == false:
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 0
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
		$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = false
		if SomaConsole.boughtAxe == true and SomaConsole.UpgradeAxe == true:
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 9
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = false

func gun_item():
		if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == false:
			$Realoading.wait_time = 0.8
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 1
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = false
		if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == true:
			$GeoGun.wait_time = 4
			$GeoGun.start()
			$Realoading.wait_time = 0.3
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 1
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.frame = 10

func shotgun_item():
		if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == false:
			$Realoading.wait_time = 1.5
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 6
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = false
		if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == true:
			$GeoGun.start()
			$GeoGun.wait_time = 4.5
			$Realoading.wait_time = 0.8
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 6
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.frame = 11


func geo_rifle_item():
		if SomaConsole.BoughtGeoRifle == true:
			$GeoGun.start()
			$GeoGun.wait_time = 3
			$Realoading.wait_time = 0.1
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.frame = 12
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.visible = true
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE.frame = 13

func _ready():
	SomaConsole.ingame = true
	$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem.visible = false

func _physics_process(delta):
	
	
	if SomaConsole.gun == true:
		if SomaConsole.boughtGun == true:
			if SomaConsole.UpgradeGun == false:
				$recargar_arma.wait_time = 1
			else:
				$recargar_arma.wait_time = 0.5

		if SomaConsole.boughtShotgun == true:
			if SomaConsole.UpgradeShotGun == false:
				$recargar_arma.wait_time = 1.4
			else:
				$recargar_arma.wait_time = 0.8

		if SomaConsole.BoughtGeoRifle == true:
				$recargar_arma.wait_time = 1.5


	if Input.is_action_just_pressed("RELOAD"):
		if SomaConsole.gun == true:
			if SomaConsole.boughtGun == true:
				if SomaConsole.UpgradeGun == false:
					if SomaConsole.bullets < 10:
						reload()
						SomaHealth.get_node("Aiming").recargar = true
				else:
					if SomaConsole.bullets < 15:
						reload()
						SomaHealth.get_node("Aiming").recargar = true
				$recargar_arma.start()
			if SomaConsole.boughtShotgun == true:
				if SomaConsole.UpgradeShotGun == false:
					if SomaConsole.bullets < 2:
						reload()
						SomaHealth.get_node("Aiming").reload()
				else:
					if SomaConsole.bullets < 4:
						reload()
						SomaHealth.get_node("Aiming").reload()
				$recargar_arma.start()
				SomaHealth.get_node("Aiming").reload()
				$recargar_arma.start()
			if SomaConsole.BoughtGeoRifle == true:
				if SomaConsole.bullets < 100:
					SomaHealth.get_node("Aiming").reload()
					$recargar_arma.start()
	
	if SomaConsole.hud_ingame == false:
		if get_global_mouse_position().x < $".".position.x:
			$MrCharlesBODY.scale.x = -1
		if get_global_mouse_position().x > $".".position.x:
			$MrCharlesBODY.scale.x = 1
	
	
	if SomaConsole.boughtBrokenGlass == true:
		SomaConsole.weapon = true
		broken_glass_item()
	if SomaConsole.boughtAxe == true:
		SomaConsole.weapon = true
		axe_item()
	if SomaConsole.boughtGun == true:
		SomaConsole.weapon = true
		gun_item()

	if SomaConsole.boughtShotgun == true:
		SomaConsole.weapon = true
		shotgun_item()

	if SomaConsole.BoughtGeoRifle == true:
		SomaConsole.weapon = true
		geo_rifle_item()
	
	if SomaConsole.boughtFlashlight == true:
		$MrCharlesBODY/Anim/Torso1/Prototipo.visible = true
	else:
		$MrCharlesBODY/Anim/Torso1/Prototipo.visible = false

	vector.y = vector.y + gravedad * delta
	get_input2()
	set_velocity(vector)
	move_and_slide()
	
	if aim == true:
		$MrCharlesBODY/AnimationTree2["parameters/zoom/current"] = 1
	else:
		$MrCharlesBODY/AnimationTree2["parameters/zoom/current"] = 0
	
	if slow == true:
			SlowMotion.signal_slow()
			if SomaConsole.gun == true:
				if aim == true:
					SlowMotion.slowmo = true
				else:
					SlowMotion.slowmo = false
	else:
		
		if aim == true:
			SlowMotion.slowmo = false
		else:
			SlowMotion.slowmo = false
		SlowMotion.slowmo = false
	
	if $RayCast2D.is_colliding():
		SlowMotion.slowmo = false
		if on_ground == false:
			speed = 50
			acc = 2
			on_ground = true
			slow = false
	else:
		slow = true
		speed = 65
		acc = 0
		on_ground = false
		$MrCharlesBODY/AnimationTree2["parameters/cameraanim/current"] = 3
		animationtree["parameters/Movement/current"] = 3
	
	if $MrCharlesBODY/Pared2.is_colliding():
		pared = true
	else:
		pared = false


	if pared == true:
		animationtree["parameters/Movement/current"] = 0
	

func get_input2():
	
	
	
	if Input.is_action_just_pressed("JUMP"):
			if SomaConsole.hud_ingame == false:
				if on_ground == true:
					vector.y = jump

	if Input.is_action_just_pressed("CLICKDER"):
			if SomaConsole.hud_ingame == false:
				if SomaConsole.gun == true:
					if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == false:
						$MrCharlesBODY/Anim/Set_Gun.play()
						$MrCharlesBODY/Anim/Set_Gun.pitch_scale = 1.52
					if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == false:
						$MrCharlesBODY/Anim/Set_Gun.play()
						$MrCharlesBODY/Anim/Set_Gun.pitch_scale = 0.90
					if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == true:
						$MrCharlesBODY/Anim/Set_Gun.play()
						$MrCharlesBODY/Anim/Set_Gun.pitch_scale = 1.65
					if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == true:
						$MrCharlesBODY/Anim/Set_Gun.play()
						$MrCharlesBODY/Anim/Set_Gun.pitch_scale = 0.80
					if SomaConsole.BoughtGeoRifle == true:
						$MrCharlesBODY/Anim/Set_Gun.play()
						$MrCharlesBODY/Anim/Set_Gun.pitch_scale = 1.10




	if Input.is_action_pressed("CLICKDER"):
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE/PointLight2D.enabled = true
			if SomaConsole.hud_ingame == false:
				if SomaConsole.gun == true:
					if SomaConsole.boughtGun == true:
						aim = true
						animationtree.set("parameters/gunblend/blend_amount", 1)
					if SomaConsole.boughtShotgun == true:
						aim = true
						animationtree.set("parameters/shotgunblend/blend_amount", 1)
					if SomaConsole.BoughtGeoRifle == true:
						aim = true
						animationtree.set("parameters/rifleblend/blend_amount", 1)
	
			
	elif Input.is_action_just_released("CLICKDER"):
			$MrCharlesBODY/Anim/Torso1/Brazo1/Brazo2/Brazo3/SomaItem/UPGRADE/PointLight2D.enabled = false
			if SomaConsole.hud_ingame == false:
				if SomaConsole.gun == true:
					if SomaConsole.boughtGun == true:
						aim = false
						animationtree.set("parameters/gunblend/blend_amount", 0)
					if SomaConsole.boughtShotgun == true:
						aim = false
						animationtree.set("parameters/shotgunblend/blend_amount", 0)
					if SomaConsole.BoughtGeoRifle == true:
						aim = false
						animationtree.set("parameters/rifleblend/blend_amount", 0)
	
	if Input.is_action_just_pressed("click"):
			if SomaConsole.hud_ingame == false:
				if SomaConsole.gun == true:
					if SomaConsole.boughtGun == true:
						if aim == true:
							if SomaConsole.bullets > 0:
								if reloading == false:
									reloading = true
									$Realoading.start()
									if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == false:
										$MrCharlesBODY/Anim/Shot.play()
									if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == true:
										$MrCharlesBODY/Anim/SilencedShot.play()
									SomaConsole.bullets -= 1
									Efectos.get_node("Node2D/EfectoNormal/AnimationPlayer").play("Shoot")
									$MrCharlesBODY/AnimationTree2.set("parameters/shoot/active",true)
									animationtree.set("parameters/gunanimation/active", true)
							if SomaConsole.bullets == 0:
								$"MrCharlesBODY/Anim/No Ammo".play()
								animationtree.set("parameters/nobullets/active", true)
							
					if SomaConsole.boughtShotgun == true:
						if aim == true:
							if SomaConsole.bullets > 0:
								if reloading == false:
									reloading = true
									$Realoading.start()
									if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == false:
										$MrCharlesBODY/Anim/Shotgun.play()
									if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == true:
										$MrCharlesBODY/Anim/Shotgun.play()
									SomaConsole.bullets -= 2
									Efectos.get_node("Node2D/EfectoNormal/AnimationPlayer").play("Shoot")
									$MrCharlesBODY/AnimationTree2.set("parameters/shoot/active",true)
									animationtree.set("parameters/gunanimation/active", true)
							if SomaConsole.bullets == 0:
								$"MrCharlesBODY/Anim/No Ammo".play()
								animationtree.set("parameters/nobullets/active", true)
						
						
					if SomaConsole.BoughtGeoRifle == true:
						if aim == true:
							if SomaConsole.bullets <= 0:
								$"MrCharlesBODY/Anim/No Ammo".play()
								$MrCharlesBODY/Anim/AKshot.stop()
								animationtree.set("parameters/nobullets/active", true)
								
								
								
	if Input.is_action_just_pressed("click"):
					if SomaConsole.BoughtGeoRifle == true:
						if aim == true:
							if SomaConsole.bullets > 0:
								$Disparar.start()
								if poder_disparar == true:
									if reloading == false:
										poder_disparar = false
										reloading = true
										$Realoading.start()
										$MrCharlesBODY/Anim/AKshot.play()
										SomaConsole.bullets -= 1
										Efectos.get_node("Node2D/EfectoNormal/AnimationPlayer").play("Shoot")
										$MrCharlesBODY/AnimationTree2.set("parameters/shoot/active",true)
										animationtree.set("parameters/gunanimation/active", true)

	if Input.is_action_just_pressed("ATTACK"):
			if SomaConsole.hud_ingame == false:
				if SomaConsole.weapon == true:
					if SomaConsole.boughtAxe == true:
						attack = true
						if attack == true:
							movement = true
							$Attack_Timer.start()
						if SomaConsole.boughtAxe == true:
							$MrCharlesBODY/Anim/MeleeAttack.play()
							$MrCharlesBODY/AnimationTree2.set("parameters/attack/active",true)
							animationtree.set("parameters/melee/active", true)
					if SomaConsole.boughtBrokenGlass == true:
						movement = true
						$MrCharlesBODY/Anim/MeleeAttack.play()
						$MrCharlesBODY/AnimationTree2.set("parameters/attack/active",true)
						animationtree.set("parameters/melee2/active", true)
				else:
					pass
	
	if Input.is_action_pressed("LEFT") and attack == false and SomaConsole.hud_ingame == false:
			$MrCharlesBODY/AnimationTree2["parameters/cameraanim/current"] = 1
			movement = true
			running = true
			vector.x = max(vector.x - acc, -speed)
			animationtree["parameters/Movement/current"] = 1

	elif Input.is_action_pressed("RIGHT") and attack == false and SomaConsole.hud_ingame == false:
			$MrCharlesBODY/AnimationTree2["parameters/cameraanim/current"] = 1
			running = true
			movement = true
			vector.x = min(vector.x + acc, speed)
			animationtree["parameters/Movement/current"] = 1
	else:
		$MrCharlesBODY/AnimationTree2["parameters/cameraanim/current"] = 0
		movement = false
		running = false
		vector.x = lerp(vector.x, 0, 0.99)
		animationtree["parameters/Movement/current"] = 0
	
	if Input.is_action_just_released("LEFT") == true:
		if movement == false:
			$Idle_Timer.start()
	elif Input.is_action_just_released("RIGHT") == true:
			$Idle_Timer.start()

	
	if Input.is_action_pressed("RUN") and running == true:
		$MrCharlesBODY/AnimationTree2["parameters/cameraanim/current"] = 2
		speed = 80
		acc = 50
		animationtree["parameters/Movement/current"] = 2
	else:
		acc = 2
		speed = 50


func _on_Idle_Timer_timeout():
	randomize()
	var emote = int(randf_range(0,2))
	match emote:
		0:
			if movement == false:
				animationtree.set("parameters/idle_one/active", true)
			else:
				animationtree.set("parameters/idle_one/active", false)
		_:
			if movement == false:
				animationtree.set("parameters/idle_two/active", true)
			else:
				animationtree.set("parameters/idle_two/active", false)


func _on_Attack_Timer_timeout():
	attack = false



func _on_GeoGun_timeout():
	if SomaConsole.UpgradeGun == true:
		SomaConsole.bullets += 1
	if SomaConsole.UpgradeShotGun == true:
		SomaConsole.bullets += 2
	if SomaConsole.BoughtGeoRifle == true:
		SomaConsole.bullets += 10


func _on_Realoading_timeout():
	reloading = false


func _on_recargar_arma_timeout():
	reload()


func _on_Disparar_timeout():
	
	poder_disparar = true
