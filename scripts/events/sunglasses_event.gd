extends Node2D

@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

var icon = preload("res://sprites/events/icons/sunglassesEvent.png")
var text = "SUNGLASSES
[font_size=12]looking good[/font_size]"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	
	player.find_child("AnimatedSprite2D").find_child("Glasses").visible = true
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
