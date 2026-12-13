extends Node2D

@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

var icon = preload("res://sprites/events/icons/drunkEvent.png")
var text = "DRUNK
[font_size=12]hope this is allowed[/font_size]"

var falling = false

var coll = false

var playerIn = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text

	$crusher.rotation_degrees = -90
	$crusher.global_position.x = randi_range(90, 1152 - 90)
	var tween = get_tree().create_tween()
	tween.tween_property($crusher, "position:y", 90, 1.0)
	await tween.finished
	await get_tree().create_timer(0.6).timeout
	falling = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if falling:
		$crusher.global_position.y += 1800 * delta
	if not falling and coll:
		if player.is_on_wall() and playerIn:
			pass
	

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
	get_parent().currentEvents.erase(self)
	queue_free()


func _on_crusher_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.velocity.x = 1800
	else:
		falling = false


func _on_crusher_body_exited(body: Node2D) -> void:
	pass # Replace with function body.
