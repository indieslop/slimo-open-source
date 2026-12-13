extends Node2D

var platform

var icon = preload("res://sprites/events/icons/tickingPlatformEvent.png")
var text = "TICKING PLATFORMS
[font_size=12]like celeste i guess, just worse[/font_size]"

@onready var room = get_tree().current_scene.find_child("room")

@onready  var platformList = [room.find_child("bottomPlatform"), room.find_child("midPlatform1"), room.find_child("midPlatform2"), room.find_child("topPlatform")]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_parent().find_child("icon").texture = icon
	get_parent().find_child("icon").find_child("RichTextLabel").text = text

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	for i in platformList:
		i.find_child("CollisionShape2D").disabled = false
		i.find_child("MeshInstance2D").self_modulate.a = 1
	
	if platform != null:
		platformList[platform].find_child("CollisionShape2D").disabled = true
		platformList[platform].find_child("MeshInstance2D").self_modulate.a = 0.2


func _on_timer_timeout() -> void:
	if platform == null:
		platform = randi_range(0, platformList.size() - 1)
	else:
		platform += 1
	if platform > platformList.size() - 1:
		platform = 0
	$tick.play()

func animationDone():
	await get_tree().create_timer(1).timeout
	get_parent().startTimer()
