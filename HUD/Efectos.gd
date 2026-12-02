extends CanvasLayer

@onready var anim = $Node2D/EfectoNormal/Low

func shoot():
	$Node2D/EfectoNormal/AnimationPlayer.play("Shoot")

func low():
	$Node2D/EfectoNormal/Low["parameters/Transiton/current"] = 1

func lowdown():
	$Node2D/EfectoNormal/Low["parameters/Transiton/current"] = 0

func lowdown2():
	$Node2D/EfectoNormal/Low["parameters/Transiton/current"] = 2
