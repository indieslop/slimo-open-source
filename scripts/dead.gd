extends Node2D

var mouseInPlay = false
var mouseInQuit = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$UIstuff.modulate = Color(1.0, 1.0, 1.0, 0.0)
	await get_tree().create_timer(1.2).timeout
	var tween = get_tree().create_tween()
	tween.tween_property($UIstuff, "modulate", Color(1.0, 1.0, 1.0, 1.0), 1.0)
	$UIstuff/stats.text = "coins collected: " + str(Globals.coinCount)
	$UIstuff/method.text = Globals.deathType
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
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
			get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	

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
