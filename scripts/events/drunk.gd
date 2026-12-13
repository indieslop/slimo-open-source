extends Node2D

var icon = preload("res://sprites/events/icons/drunkEvent.png")
var text = "DRUNK
[font_size=12]hope this is allowed[/font_size]"

var time = 0

@onready var camera = get_tree().current_scene.find_child("Camera2D")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	time += delta
	
	camera.zoom.x = 1 + sin(time * 1.6) * 0.02
	camera.zoom.y = 1 + -sin(time * 1.3) * 0.02
	camera.rotation_degrees = sin(time * 2) * 0.5
	
func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
