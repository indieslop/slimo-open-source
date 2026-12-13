extends Node2D

@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

var icon = preload("res://sprites/events/icons/truckEvent.png")
var text = "TRUCK
[font_size=12]the driver feels very bad[/font_size]"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text
	
	var tween = get_tree().create_tween()
	tween.tween_property($trafficLight, "position:y", 534.0, .4).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	$trafficLight.play()
	await get_tree().create_timer(1).timeout
	$honk.play()
	await get_tree().create_timer(.7).timeout
	$screechCrash.play()
	await get_tree().create_timer(.8).timeout
	var tween2 = get_tree().create_tween()
	tween2.tween_property($truck, "position:x", -288.0, .3)
	await tween2.finished
	await get_tree().create_timer(0.3).timeout
	var tween3 = get_tree().create_tween()
	tween3.tween_property($trafficLight, "position:y", 686.0, .4).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	pass
	

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		Globals.deathType = "hit by a truck"
		get_tree().change_scene_to_file("res://scenes/dead.tscn")


func _on_screech_crash_finished() -> void:
	get_parent().currentEvents.erase(self)
	queue_free()
