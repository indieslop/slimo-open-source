extends Node

var menuEnabled = false

var currentOption

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Globals.musicValue == null:
		Globals.musicValue = .5
		Globals.effectValue = .5
	else:
		$ColorRect/musicSlider.value = Globals.musicValue
		$ColorRect/effectsSlider.value = Globals.effectValue

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if get_tree().current_scene:
		if get_tree().current_scene.name == "game":
			if get_tree().current_scene.find_child("announcer"): # cause it gets deleted sometimes
				if menuEnabled or get_tree().current_scene.find_child("announcer").on:
					get_tree().paused = true
				else:
					get_tree().paused = false
			else:
				if menuEnabled:
					get_tree().paused = true
				else:
					get_tree().paused = false
			
			
			if Input.is_action_just_pressed("ui_cancel"):
				if menuEnabled:
					menuEnabled = false
				elif not menuEnabled:
					menuEnabled = true
					$ColorRect/noSettings.visible = false
				
			if menuEnabled:
				$ColorRect.visible = true
			else:
				$ColorRect.visible = false
		
			if currentOption:
				if currentOption == "resume":
					$ColorRect/resume.add_theme_color_override("font_color", Color(0.447, 0.447, 0.447, 1.0))
					if Input.is_action_just_pressed("select"):
						menuEnabled = false
						$select.pitch_scale = 1.4
						$select.play()
				else:
					$ColorRect/resume.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
					
				if currentOption == "settings":
					$ColorRect/settings.add_theme_color_override("font_color", Color(0.447, 0.447, 0.447, 1.0))
					if Input.is_action_just_pressed("select"):
						$ColorRect/noSettings.visible = true
						$select.pitch_scale = 1.4
						$select.play()
				else:
					$ColorRect/settings.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
					
				if currentOption == "quit":
					$ColorRect/quit.add_theme_color_override("font_color", Color(0.447, 0.447, 0.447, 1.0))
					if Input.is_action_just_pressed("select"):
						$select.pitch_scale = 1.4
						$select.play()
						get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
				else:
					$ColorRect/quit.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
				
				

			
			else:
				$ColorRect/resume.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
				$ColorRect/settings.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
				$ColorRect/quit.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 1.0))
		
	Globals.effectValue = $ColorRect/effectsSlider.value
	Globals.musicValue = $ColorRect/musicSlider.value

	AudioServer.set_bus_volume_linear(
	AudioServer.get_bus_index("soundEffects"),
		Globals.effectValue
	)

	AudioServer.set_bus_volume_linear(
		AudioServer.get_bus_index("music"),
		Globals.musicValue
	)

func _on_resume_area_mouse_entered() -> void:
	currentOption = "resume"
	$select.pitch_scale = 1
	$select.play()
func _on_resume_area_mouse_exited() -> void:
	currentOption = null

func _on_settings_area_mouse_entered() -> void:
	currentOption = "settings"
	$select.pitch_scale = 1
	$select.play()
func _on_settings_area_mouse_exited() -> void:
	currentOption = null

func _on_quit_area_mouse_entered() -> void:
	currentOption = "quit"
	$select.pitch_scale = 1
	$select.play()
func _on_quit_area_mouse_exited() -> void:
	currentOption = null
