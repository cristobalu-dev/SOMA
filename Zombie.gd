extends Node2D

@export var animation = 0
@export var type = 1


func type():
	if type == 0:
		$Anim/Torso1.frame = 12
		
		$Anim/Torso1/Brazo1.frame = 24
		$Anim/Torso1/Brazo1/Brazo2.frame = 30
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 36
		
		$Anim/Torso1/Brazo4.frame = 24
		$Anim/Torso1/Brazo4/Brazo5.frame = 30
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 36
		
		$"Anim/Torso1/Cabeza".frame = 0
		$"Anim/Torso1/Cabeza/Mandíbula".frame = 6
		
		$Anim/Torso1/Torso2.frame = 18
		
		$Anim/Torso1/Torso2/Pierna1.frame = 42
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 48
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 54
		
		$Anim/Torso1/Torso2/Pierna4.frame = 42
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 48
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 54

	if type == 1:
		$Anim/Torso1.frame = 13
		
		$Anim/Torso1/Brazo1.frame = 25
		$Anim/Torso1/Brazo1/Brazo2.frame = 31
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 37
		
		$Anim/Torso1/Brazo4.frame = 25
		$Anim/Torso1/Brazo4/Brazo5.frame = 31
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 37
		
		$"Anim/Torso1/Cabeza".frame = 1
		$"Anim/Torso1/Cabeza/Mandíbula".frame = 7
		
		$Anim/Torso1/Torso2.frame = 19
		
		$Anim/Torso1/Torso2/Pierna1.frame = 43
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 49
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 55
		
		$Anim/Torso1/Torso2/Pierna4.frame = 43
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 49
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 55

	if type == 2:
		$Anim/Torso1.frame = 14
		
		$Anim/Torso1/Brazo1.frame = 26
		$Anim/Torso1/Brazo1/Brazo2.frame = 32
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 38
		
		$Anim/Torso1/Brazo4.frame = 26
		$Anim/Torso1/Brazo4/Brazo5.frame = 32
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 38
		
		$"Anim/Torso1/Cabeza".frame = 2
		$"Anim/Torso1/Cabeza/Mandíbula".frame = 8
		
		$Anim/Torso1/Torso2.frame = 20
		
		$Anim/Torso1/Torso2/Pierna1.frame = 44
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 50
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 56
		
		$Anim/Torso1/Torso2/Pierna4.frame = 44
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 50
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 56

	if type == 3:
		$Anim/Torso1.frame = 15
		
		$Anim/Torso1/Brazo1.frame = 27
		$Anim/Torso1/Brazo1/Brazo2.frame = 33
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 39
		
		$Anim/Torso1/Brazo4.frame = 27
		$Anim/Torso1/Brazo4/Brazo5.frame = 33
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 39
		
		$"Anim/Torso1/Cabeza".frame = 3
		$"Anim/Torso1/Cabeza/Mandíbula".frame = 9
		
		$Anim/Torso1/Torso2.frame = 21
		
		$Anim/Torso1/Torso2/Pierna1.frame = 45
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 51
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 57
		
		$Anim/Torso1/Torso2/Pierna4.frame = 45
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 51
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 57


	if type == 4:
		$Anim/Torso1.frame = 16
		
		$Anim/Torso1/Brazo1.frame = 28
		$Anim/Torso1/Brazo1/Brazo2.frame = 34
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 40
		
		$Anim/Torso1/Brazo4.frame = 28
		$Anim/Torso1/Brazo4/Brazo5.frame = 34
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 40
		
		$"Anim/Torso1/Cabeza".frame = 4
		$"Anim/Torso1/Cabeza/Mandíbula".frame = 10
		
		$Anim/Torso1/Torso2.frame = 22
		
		$Anim/Torso1/Torso2/Pierna1.frame = 46
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 52
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 58
		
		$Anim/Torso1/Torso2/Pierna4.frame = 46
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 52
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 58

	if type == 5:
		$Anim/Torso1.frame = 17
		
		$Anim/Torso1/Brazo1.frame = 29
		$Anim/Torso1/Brazo1/Brazo2.frame = 35
		$Anim/Torso1/Brazo1/Brazo2/Brazo3.frame = 41
		
		$Anim/Torso1/Brazo4.frame = 29
		$Anim/Torso1/Brazo4/Brazo5.frame = 35
		$Anim/Torso1/Brazo4/Brazo5/Brazo6.frame = 41
		
		$"Anim/Torso1/Cabeza".frame = 5
		$"Anim/Torso1/Cabeza/Mandíbula".frame = 11
		
		$Anim/Torso1/Torso2.frame = 23
		
		$Anim/Torso1/Torso2/Pierna1.frame = 47
		$Anim/Torso1/Torso2/Pierna1/Pierna2.frame = 53
		$Anim/Torso1/Torso2/Pierna1/Pierna2/Pierna3.frame = 59
		
		$Anim/Torso1/Torso2/Pierna4.frame = 47
		$Anim/Torso1/Torso2/Pierna4/Pierna5.frame = 53
		$Anim/Torso1/Torso2/Pierna4/Pierna5/Pierna6.frame = 59

func anim():
	if animation == 0:
		pass
	if animation == 1:
		$AnimationTree["parameters/MOV/current"] = 0
		
	#WALK
	if animation == 2:
		$AnimationTree["parameters/MOV/current"] = 1
	if animation == 3:
		$AnimationTree["parameters/MOV/current"] = 2
	if animation == 4:
		$AnimationTree["parameters/MOV/current"] = 3
	#RUN
	if animation == 5:
		$AnimationTree["parameters/MOV/current"] = 4
	if animation == 6:
		$AnimationTree["parameters/MOV/current"] = 5


	#FALL
	if animation == 7:
		$AnimationTree["parameters/MOV/current"] = 6
func _physics_process(delta):
	type()
	anim()
