extends Node2D

@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

var icon = preload("res://sprites/events/icons/medusaEvent.png")
var text = "MEDUSA
[font_size=12]cheers perseus[/font_size]"

var active = false
var facing

var frozePlayer = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$medusa.play("closed")
	if randi_range(1, 2) == 1:
		facing = 1
	else:
		facing = -1
		$medusa.flip_h = true
	
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	await get_tree().create_timer(0.4).timeout
	var tween = get_tree().create_tween()
	tween.tween_property($medusa, "position:y", 648 * 0.5, .4).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	await tween.finished
	await get_tree().create_timer(.8).timeout
	$medusa.play("open")
	await get_tree().create_timer(.2).timeout
	var tween2 = get_tree().create_tween()
	if facing == 1:
		tween2.tween_property($medusa, "position:x", -200, .5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	elif facing == -1:
		tween2.tween_property($medusa, "position:x", 1352, .5).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if $medusa.animation == "open":
		if facing == 1:
			if player.global_position.x < $medusa.global_position.x and not frozePlayer:
				player.find_child("movement").freeze(1.5)
				frozePlayer = true
		elif facing == -1:
			if player.global_position.x > $medusa.global_position.x and not frozePlayer:
				player.find_child("movement").freeze(1.5)
				frozePlayer = true


func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
	get_parent().currentEvents.erase(self)
	queue_free()
