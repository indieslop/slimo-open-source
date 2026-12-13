extends Node2D

var icon = preload("res://sprites/events/icons/laserEvent.png")
var text = "LASER
[font_size=12]ouch[/font_size]"

@onready var pointA
@onready var pointB
@onready var pointBTarget

var starting = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	
	plotPoints()
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if starting:
		$Line2D.clear_points()
		pointB = pointB.move_toward(pointBTarget, 1000 * delta)
	
		$Line2D.add_point(pointA, 0)
		$Line2D.add_point(pointB, 1)
	else:
		$RayCast2D.force_raycast_update()
		if $RayCast2D.is_colliding():
			if $RayCast2D.get_collider().is_in_group("player"):
				Globals.deathType = "disintegrated by a laser"
				get_tree().change_scene_to_file("res://scenes/dead.tscn")

func plotPoints():
	$Line2D.self_modulate = Color(1.0, 1.0, 1.0, 1.0)
	pointA = Vector2(-10, randi_range(0, 648))
	pointB = pointA
	pointBTarget = Vector2(1162, randi_range(0, 648))
	starting = true
	
	$Line2D.gradient.set_color(0, Color(1.0, 0.573, 0.51, 1.0))
	$Line2D.gradient.set_color(1, Color(1.0, 0.573, 0.51, 0))
	$laser.play()
	await get_tree().create_timer(1.6).timeout
	starting = false
	shoot()
	

func shoot():
	$Line2D.gradient.set_color(0, Color(1.0, 0.0, 0.0, 1.0))
	$Line2D.gradient.set_color(1, Color(1.0, 0.0, 0.0, 1.0))
	
	$RayCast2D.position = pointA
	$RayCast2D.target_position = pointB - pointA
	
	await get_tree().create_timer(1.7).timeout
	$RayCast2D.position = Vector2(0, 0)
	$RayCast2D.target_position = Vector2(0, 0)

	var tween0 = get_tree().create_tween()
	tween0.tween_property($Line2D, "self_modulate", Color(1.0, 1.0, 1.0, 0.0), 0.8)
	
	await tween0.finished
	$Line2D.clear_points()
	$Line2D.gradient.set_color(0, Color(1.0, 0.573, 0.51, 0))
	$Line2D.gradient.set_color(1, Color(1.0, 0.573, 0.51, 0))
	await get_tree().create_timer(.8).timeout
	plotPoints()

	
	


func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
