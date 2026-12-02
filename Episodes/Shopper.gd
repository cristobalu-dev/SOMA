extends Node2D

func cabeza1():
	$Torso1/Cabeza.texture = SomaConsole.mrcharles1
func cabeza2():
	$Torso1/Cabeza.texture = SomaConsole.mrcharles2
func cabeza3():
	$Torso1/Cabeza.texture = SomaConsole.mrcharles3
func cabeza4():
	$Torso1/Cabeza.texture = SomaConsole.mrcharles4


func body1():
	$Torso1.texture = SomaConsole.mrcharles1
	$Torso1/Brazo1/Brazo2/Brazo3.texture = SomaConsole.mrcharles1
	$Torso1/Brazo1/Brazo2.texture = SomaConsole.mrcharles1
	$Torso1/Brazo1.texture = SomaConsole.mrcharles1
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles1
	$Torso1/Brazo4/Brazo5.texture = SomaConsole.mrcharles1
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles1
	$Torso1/Bata1/Bata2.texture = SomaConsole.mrcharles1
	$Torso1/Bata1.texture = SomaConsole.mrcharles1
	$Torso1/Bata3/Bata4.texture = SomaConsole.mrcharles1
	$Torso1/Bata3.texture = SomaConsole.mrcharles1



func body2():
	$Torso1.texture = SomaConsole.mrcharles2
	$Torso1/Brazo1/Brazo2/Brazo3.texture = SomaConsole.mrcharles2
	$Torso1/Brazo1/Brazo2.texture = SomaConsole.mrcharles2
	$Torso1/Brazo1.texture = SomaConsole.mrcharles2
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles2
	$Torso1/Brazo4/Brazo5.texture = SomaConsole.mrcharles2
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles2
	$Torso1/Bata1/Bata2.texture = SomaConsole.mrcharles2
	$Torso1/Bata1.texture = SomaConsole.mrcharles2
	$Torso1/Bata3/Bata4.texture = SomaConsole.mrcharles2
	$Torso1/Bata3.texture = SomaConsole.mrcharles2


func body3():
	$Torso1.texture = SomaConsole.mrcharles3
	$Torso1/Brazo1/Brazo2/Brazo3.texture = SomaConsole.mrcharles3
	$Torso1/Brazo1/Brazo2.texture = SomaConsole.mrcharles3
	$Torso1/Brazo1.texture = SomaConsole.mrcharles3
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles3
	$Torso1/Brazo4/Brazo5.texture = SomaConsole.mrcharles3
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles3
	$Torso1/Bata1/Bata2.texture = SomaConsole.mrcharles3
	$Torso1/Bata1.texture = SomaConsole.mrcharles3
	$Torso1/Bata3/Bata4.texture = SomaConsole.mrcharles3
	$Torso1/Bata3.texture = SomaConsole.mrcharles3


func body4():
	$Torso1.texture = SomaConsole.mrcharles4
	$Torso1/Brazo1/Brazo2/Brazo3.texture = SomaConsole.mrcharles4
	$Torso1/Brazo1/Brazo2.texture = SomaConsole.mrcharles4
	$Torso1/Brazo1.texture = SomaConsole.mrcharles4
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles4
	$Torso1/Brazo4/Brazo5.texture = SomaConsole.mrcharles4
	$Torso1/Brazo4/Brazo5/Brazo6.texture = SomaConsole.mrcharles4
	$Torso1/Bata1/Bata2.texture = SomaConsole.mrcharles4
	$Torso1/Bata1.texture = SomaConsole.mrcharles4
	$Torso1/Bata3/Bata4.texture = SomaConsole.mrcharles4
	$Torso1/Bata3.texture = SomaConsole.mrcharles4

func _ready():
	randomize()
	var head = int(randf_range(0,4))
	match head:
		0:
			cabeza1()
		1:
			cabeza2()
		2:
			cabeza3()
		_:
			cabeza4()
	randomize()
	var body = int(randf_range(0,4))
	match body:
		0:
			body1()
		1:
			body2()
		2:
			body3()
		_:
			body4()
