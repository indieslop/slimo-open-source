extends Node2D

@onready var player = $".."
@onready var movement = $"../movement"
@onready var sprite = $"../AnimatedSprite2D"

var minScaleY = .4
var maxScaleX = .8

var OGoffset

var landed = false

var prevPlayerYvel = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Engine.time_scale = 1
	OGoffset = $"../AnimatedSprite2D".offset
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var skew2 = (player.velocity.x / movement.maxSpeed) * 0.2
	sprite.skew = skew2
	
	var stretchY = 0.5 + (-player.velocity.y) / 5000
	var stretchX = 0.5 + (player.velocity.y) / 5000
	
	sprite.scale = sprite.scale.move_toward(Vector2(stretchX, stretchY), 5 * delta)
	
	if sprite.scale.y < minScaleY:
		sprite.scale.y = minScaleY
	if sprite.scale.x > maxScaleX:
		sprite.scale.x = maxScaleX
	
	if player.velocity.y >= movement.terminalVelocity:
		$"../AnimatedSprite2D".offset = OGoffset + Vector2(randf_range(-15, 15), randf_range(-15, 15))
		
	else:
		$"../AnimatedSprite2D".offset = OGoffset
	
	if movement.frozen:
		$"../AnimatedSprite2D".play("stone")
	else:
		$"../AnimatedSprite2D".play("idle")
	
	
	
	if not landed:
		if player.is_on_floor():
			landed = true
			$"../land".pitch_scale = randf_range(0.8, 1.2)
			$"../land".volume_db = -30 + clamp(prevPlayerYvel / 150, 0, 20)
			$"../land".play()
	else:
		if not player.is_on_floor():
			landed = false
	
	prevPlayerYvel = player.velocity.y
