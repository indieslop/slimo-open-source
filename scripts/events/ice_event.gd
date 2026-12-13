extends Node2D

@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

var icon = preload("res://sprites/events/icons/iceEvent.png")
var text = "ICE
[font_size=12]slippy and slidy[/font_size]"

@onready var room = get_tree().current_scene.find_child("room")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$freeze.play()
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if player.is_on_floor():
		player.find_child("movement").acceleration = 12000 * 0.2
	else:
		player.find_child("movement").acceleration = 12000
	
	room.modulate = Color(0.694, 1.0, 1.0, 1.0)

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
