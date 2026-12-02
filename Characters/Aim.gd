extends Node2D

var reload = 0
var recargar = false

func reloading():
	if recargar == true:
		if SomaConsole.boughtGun == true:
			if SomaConsole.UpgradeGun == false:
				reload += 1.8
			else:
				reload += 2.5

		if SomaConsole.boughtShotgun == true:
			if SomaConsole.UpgradeShotGun == false:
				reload += 0.5
			else:
				reload += 1

		if SomaConsole.BoughtGeoRifle == true:
			reload += 2

func _physics_process(delta):
	
	
	$reloading.value = reload
	
	reloading()

	if reload <= 0:
		$reloading.visible = false

	if reload > 0:
		$reloading.visible = true

	if reload > 100:
		recargar = false
		reload = 0
	
	if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == false:
		$Bullets.text = (str(SomaConsole.bullets)+"/"+str(SomaConsole.cargador))

	if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == true:
		$Bullets.text = (str(SomaConsole.bullets)+"/"+str(SomaConsole.cargador))
	

	if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == false:
		$Bullets.text = (str(SomaConsole.bullets)+"/"+str(SomaConsole.cargador))

	if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == true:
		$Bullets.text = (str(SomaConsole.bullets)+"/"+str(SomaConsole.cargador))

	if SomaConsole.BoughtGeoRifle == true:
		$Bullets.text = (str(SomaConsole.bullets)+"/"+str(SomaConsole.cargador))


	if SomaConsole.gun == true:
		$Bullets.visible = true
	else:
		$Bullets.visible = false
	
	position = lerp(position, get_global_mouse_position(), 0.5)


func _on_Shot_body_entered(body):
	SomaConsole.bullets += 1
