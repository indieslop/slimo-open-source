extends Node2D


@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

var icon = preload("res://sprites/events/icons/anvilEvent.png")
var text = "ANVIL
[font_size=12]courtesy of... not acme[/font_size]"

var landed = false

var frozen = true

var yVel = 400

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	
	
	await get_tree().create_timer(1.3).timeout
	$anvil.global_position.x = player.global_position.x
	if $anvil.global_position.x < 60:
		$anvil.global_position.x = 60
	elif $anvil.global_position.x > 1092:
		$anvil.global_position.x = 1092
	frozen = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not frozen:
		if not landed:
			yVel += 2000 * delta
			$anvil.global_position.y += yVel * delta
		

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
	get_parent().currentEvents.erase(self)
	queue_free()


func _on_anvil_body_entered(body: Node2D) -> void:
	if not frozen:
		if not landed:
			if body.is_in_group("player"):
				Globals.deathType = "crushed by an anvil"
				get_tree().change_scene_to_file("res://scenes/dead.tscn")
			else:
				$bang.play()
				landed = true
				await get_tree().create_timer(0.2).timeout
				var tween = get_tree().create_tween()
				tween.tween_property($anvil/Anvil, "self_modulate", Color(1.0, 1.0, 1.0, 0.0), 1.0)
			
			
