extends Node2D

var icon = preload("res://sprites/events/icons/sniperEvent.png")
var text = "SNIPER
[font_size=12]not foreshadowing[/font_size]"

var playerIn = false
var idle = false

var speed = 450

var pos = Vector2(0, 0)
var roaming = false

@onready var sniper = $sniper

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	
	roam()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if roaming:
		sniper.global_position = sniper.global_position.move_toward(pos, speed * delta)
		if round(sniper.global_position) == round(pos):
			roaming = false
			await get_tree().create_timer(.5).timeout
			shoot()

func roam():
	pos = Vector2(randi_range(150, 1002), randi_range(150, 498))
	roaming = true
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		playerIn = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		playerIn = false

func shoot():
	$shoot.play()
	if playerIn:
		Globals.deathType = "shot by a sniper"
		get_tree().change_scene_to_file("res://scenes/dead.tscn")
	else:
		await get_tree().create_timer(1.2).timeout
		roam()

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
