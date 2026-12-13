extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var player = $"../player"

	if player.global_position.y > 666:
		player.global_position.y = -18

		var distanceFromMid = player.global_position.x - 576
		player.global_position.x = 576 - distanceFromMid
