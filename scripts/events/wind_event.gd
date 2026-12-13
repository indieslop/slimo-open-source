extends Node2D

@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

var icon = preload("res://sprites/events/icons/fanEvent.png")
var text = "WIND
[font_size=12]oooh it pushes you ooooooh[/font_size]"


var side
var windSpeed = 800

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	
	var random = randi_range(1, 2)
	if random == 1:
		side = -1
	elif random == 2:
		side = 1
	
	player.find_child("movement").velocityOffset = Vector2(250 * side, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	$wind1.global_position.x += windSpeed * delta * side
	if side == 1:
		if $wind1.global_position.x > 576.0:
			$wind1.global_position.x = -576.0
	elif side == -1:
		if $wind1.global_position.x < -1728.0:
			$wind1.global_position.x = -576.0

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
