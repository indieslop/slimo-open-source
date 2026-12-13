extends Node2D

var dead = false

var tween

var time = 0

var random = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Coin.scale = Vector2(0, 0)
	random = randi_range(1, 2)
	if random == 1:
		random = 1
	if random == 2:
		random = -1
	
	
	var startTween = get_tree().create_tween()
	startTween.tween_property($Coin, "scale", Vector2(0.5, 0.5), 0.6).set_trans(Tween.TRANS_BACK)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	time += delta * random
	
	$Coin.rotation_degrees = sin(time * 2) * 15
	
	
	if dead:
		if tween == null:
			$ding.pitch_scale = randf_range(0.8, 1.15)
			$ding.play()
			tween = get_tree().create_tween()
			tween.tween_property($Coin, "scale", Vector2(0, 0), 0.6).set_trans(Tween.TRANS_BACK)
		await tween.finished
		queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if not dead:
		if body.is_in_group("player"):
			dead = true
			Globals.coinCount += 1
			$Area2D/CollisionShape2D.disabled = true
		else:
			queue_free()
