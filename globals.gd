extends Node

var coinCount = 0
var totalCoinCount

var prevCoinCount = 0

var effectValue
var musicValue

var deathType = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if FileAccess.file_exists("user://coinCount.txt"):
		var save = FileAccess.open("user://coinCount.txt", FileAccess.READ)
		totalCoinCount = int(save.get_as_text())
		save.close()
	else:
		var save = FileAccess.open("user://coinCount.txt", FileAccess.WRITE)
		save.store_string("0") 
		save = FileAccess.open("user://coinCount.txt", FileAccess.READ)
		totalCoinCount = int(save.get_as_text())
		save.close()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if coinCount > prevCoinCount:
		prevCoinCount += 1
		totalCoinCount += 1
		
		if get_tree().current_scene.find_child("events"):
			get_tree().current_scene.find_child("events").coinCollected()
			get_tree().current_scene.find_child("coinTracker").coinCollected()
		
		var save = FileAccess.open("user://coinCount.txt", FileAccess.WRITE)
		
		save.store_string(str(totalCoinCount)) 
		
		save.close()
	
