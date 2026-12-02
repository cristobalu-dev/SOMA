extends CanvasLayer

func _ready():
	$AnimationPlayer.play("Nueva Animación")


func _physics_process(delta):
	if SomaConsole.es == true:
		$JUSTCHRIS.frame = 0
	else:
		$JUSTCHRIS.frame = 1


func _on_AnimationPlayer_animation_finished(anim_name):
	get_tree().change_scene_to_file("res://SCENES/MainMenu2.tscn")
