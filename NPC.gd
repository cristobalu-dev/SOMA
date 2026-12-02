extends Node2D


@export var animation = 0
@export var color = 0

func _physics_process(delta):
	if animation == 0:
		pass
	if animation == 1:
		$AnimationTree["parameters/Movement/current"] = 0
	if animation == 2:
		$AnimationTree["parameters/Movement/current"] = 1
	if animation == 3:
		$AnimationTree["parameters/Movement/current"] = 2
	if animation == 4:
		$AnimationTree["parameters/Movement/current"] = 3
