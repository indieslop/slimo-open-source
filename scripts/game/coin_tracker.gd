extends Node2D


@onready var player : CharacterBody2D = get_tree().current_scene.find_child("player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if $Timer.time_left !=0:
		$Label.text = str($Timer.time_left).substr(0, 3)
		$Label.global_position = player.global_position + Vector2(-20, -40)


func _on_timer_timeout() -> void:
	Globals.deathType = "didnt get a coin within 5 seconds"
	get_tree().change_scene_to_file("res://scenes/dead.tscn")

func coinCollected():
	$help.visible = false
	$Timer.stop()
	$Timer.start()
