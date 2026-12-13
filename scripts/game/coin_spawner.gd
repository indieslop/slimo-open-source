extends Node2D

var currentCoin

var coinScene = preload("res://scenes/coin.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if currentCoin == null:
		var node = coinScene.instantiate()
		get_tree().current_scene.add_child(node)
		node.global_position = randomPos()
		currentCoin = node
	elif currentCoin.dead:
		var node = coinScene.instantiate()
		get_tree().current_scene.add_child(node)
		node.global_position = randomPos()
		currentCoin = node
		
		
func randomPos():
	var newPos = Vector2(randf_range(100, 1052), randf_range(100, 548))
	if (newPos - $"../player".global_position).length() < 180:
		return randomPos()
	else:
		return newPos
