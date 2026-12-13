extends Node2D

var maxSpeed = 800
var acceleration = 12000
var jumpPower = -1200 
var gravity = 3500

var terminalVelocity = 2200

var velocityOffset = Vector2(0, 0)

@onready var player = $".."

var jumpCancelled = false

var frozen = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not frozen:
		player.velocity -= velocityOffset
		$"../AnimatedSprite2D".play("idle")
		
		if player.is_on_floor(): # jumping and whatever
			jumpCancelled = false
			if Input.is_action_just_pressed("jump"):
				player.velocity.y = jumpPower
		else:
			player.velocity.y += gravity * delta
			if player.velocity.y > terminalVelocity:
				player.velocity.y = terminalVelocity
			
			if Input.is_action_just_released("jump") and player.velocity.y < 0:
				jumpCancelled = true
				
		if jumpCancelled and player.velocity.y < 0: # jump cancelling
			gravity = 3500 * 3.5
		else:
			gravity = 3500
		
		var dir = 0 # sideways movement
		if Input.is_action_pressed("left"):
			dir -= 1
		if Input.is_action_pressed("right"):
			dir += 1
		player.velocity.x = move_toward(player.velocity.x, maxSpeed * dir, acceleration * delta)
		
		player.velocity += velocityOffset
	else:
		player.velocity = Vector2(0, 0)
		
		
	player.move_and_slide()

func freeze(time):
	$"../turnToStone".play()
	frozen = true
	await get_tree().create_timer(time).timeout
	frozen = false
	$"../turnToNormal".play()
