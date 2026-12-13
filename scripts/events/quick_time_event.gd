extends Node2D

var icon = preload("res://sprites/events/icons/quickTimeEvent.png")
var text = "QUICK TIME EVENT
[font_size=12]this is funny if you look at the source code[/font_size]" # if you bothered to check, the joke is that this phrase already ends in "event", and i already ended all other event file names WITH event

var clicked = false
var mouseIn = false

var uhStarted = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$MeshInstance2D.mesh.height = 0.001
	$MeshInstance2D.mesh.radius = 0.001
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	
	global_position = Vector2(randi_range(50, 1152 - 50), randi_range(50, 648 - 50))
	
	await get_tree().create_timer(.6).timeout
	$Timer.start()
	uhStarted = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not clicked and uhStarted:
		$MeshInstance2D.mesh.height = ($Timer.wait_time - $Timer.time_left) * 47 # idk why 47 it js works
		$MeshInstance2D.mesh.radius = $MeshInstance2D.mesh.height * 0.5
		if mouseIn and Input.is_action_just_pressed("leftClick"):
			clicked = true
			$Timer.stop()
			
			var tween = get_tree().create_tween()
			tween.tween_property(self, "scale", Vector2(0, 0), 0.6).set_trans(Tween.TRANS_BACK)
	if $MeshInstance2D.mesh.height > 1:
		$MeshInstance2D.visible = true
	else:
		$MeshInstance2D.visible = false
			
			
func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
	get_parent().currentEvents.erase(self)
	queue_free()

func _on_timer_timeout() -> void:
	Globals.deathType = "didnt hit the quick time event"
	get_tree().change_scene_to_file("res://scenes/dead.tscn")


func _on_area_2d_mouse_entered() -> void:
	mouseIn = true


func _on_area_2d_mouse_exited() -> void:
	mouseIn = false
