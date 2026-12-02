extends Sprite2D

func rand_gun():
	randomize()
	var aim = int(randf_range(0,6))
	match aim:
		0:
			$".".frame = 0
		1:
			$".".frame = 1
		3:
			$".".frame = 2
		4:
			$".".frame = 4
		5:
			$".".frame = 5
		6:
			$".".frame = 6
		_:
			$".".frame = 7

func _ready():
	$".".frame = 0

func _process(delta):
	rotation +=1*delta

func _physics_process(delta):
	if SomaConsole.boughtBrokenGlass == true:
		$".".frame = 0
	if SomaConsole.boughtAxe == true:
		$".".frame = 0
	if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == false:
		$".".frame = 1
	if SomaConsole.boughtGun == true and SomaConsole.UpgradeGun == true:
		$".".frame = 5

	if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == false:
		$".".frame = 4

	if SomaConsole.boughtShotgun == true and SomaConsole.UpgradeShotGun == true:
		$".".frame = 6

	if SomaConsole.BoughtGeoRifle == true:
		$".".frame = 7
