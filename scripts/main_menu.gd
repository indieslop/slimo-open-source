extends Node2D

var mouseInPlay = false
var mouseInQuit = false

var time = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("hj")
	get_tree().paused = false
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	time += delta
	
	$Idle2.rotation_degrees = 11.2 + sin(time * .3) * 20
	$Coin.rotation_degrees = -29.3 + sin(time * .3 + 87) * 16
	
	$"UIstuff/try again".self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	$"UIstuff/quit".self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	
	if mouseInPlay:
		$"UIstuff/try again".self_modulate = Color(0.447, 0.447, 0.447, 1.0)
		if Input.is_action_just_released("select"):
			$select.pitch_scale = 1.4
			$select.play()
			Globals.coinCount = 0
			Globals.prevCoinCount = 0
			get_tree().change_scene_to_file("res://game.tscn")
	elif mouseInQuit:
		$"UIstuff/quit".self_modulate = Color(0.447, 0.447, 0.447, 1.0)
		if Input.is_action_just_released("select"):
			$select.pitch_scale = 1.4
			$select.play()
			get_tree().quit()
	

func _on_play_area_mouse_entered() -> void:
	mouseInPlay = true
	$select.pitch_scale = 1
	$select.play()
func _on_play_area_mouse_exited() -> void:
	mouseInPlay = false

func _on_quit_area_mouse_entered() -> void:
	mouseInQuit = true
	$select.pitch_scale = 1
	$select.play()
func _on_quit_area_mouse_exited() -> void:
	mouseInQuit = false
