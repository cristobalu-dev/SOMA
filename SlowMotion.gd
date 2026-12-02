extends Node

var slowmo: bool = false
@onready var tween = $Tween

func _ready():
	slowmo = false


@export var normal_time_scale: float = 1.0
@export var slow_time_scale: float = 0.5

@export var enter_time_scale: float = 0.5
@export var quit_time_scale: float = 0.25

func tween_in():
	tween.stop_all()
	tween.interpolate_property(Engine, "time_scale", Engine.time_scale, slow_time_scale, enter_time_scale,Tween.TRANS_SINE,Tween.EASE_IN_OUT)
	tween.start()
	
	await tween.tween_completed
	start()

func tween_out():
	tween.stop_all()
	tween.interpolate_property(Engine, "time_scale", Engine.time_scale, normal_time_scale,quit_time_scale,Tween.TRANS_SINE,Tween.EASE_IN_OUT)
	tween.start()
	
	await tween.tween_completed
	end()

func start():
	Efectos.low()
	slowmo = true
	Engine.time_scale = slow_time_scale


func end():
	if SomaHealth.soma > 30:
		Efectos.lowdown()
	else:
		Efectos.lowdown2()
	slowmo = false
	Engine.time_scale = normal_time_scale
	

func signal_slow():
	if slowmo == true:
		start()
	else:
		end()
