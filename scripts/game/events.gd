extends Node2D

@onready var announcer = $"../announcer"

var events = [preload("res://scenes/events/ice_event.tscn"), 
			preload("res://scenes/events/ticking_platforms_event.tscn"), 
			preload("res://scenes/events/sniper_event.tscn"), 
			preload("res://scenes/events/wind_event.tscn"), 
			preload("res://scenes/events/sunglasses_event.tscn"),
			preload("res://scenes/events/truck_event.tscn"),
			preload("res://scenes/events/intense_event.tscn"),
			preload("res://scenes/events/anvil_event.tscn"),
			preload("res://scenes/events/laser_event.tscn"),
			preload("res://scenes/events/quick_time_event.tscn"),
			preload("res://scenes/events/drunk.tscn"),
			preload("res://scenes/events/medusa_event.tscn")]

var repeatableEvents = [preload("res://scenes/events/truck_event.tscn"), 
						preload("res://scenes/events/anvil_event.tscn"), 
						preload("res://scenes/events/quick_time_event.tscn"),
						preload("res://scenes/events/medusa_event.tscn")]

var currentEvents = []

var eventable = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#events = [preload("res://scenes/events/medusa_event.tscn")] # to test specific ones
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if eventable:
		if $eventTimer.time_left < 0.75 * $eventTimer.wait_time and $eventTimer.time_left > 0.5 * $eventTimer.wait_time:
			if $scale/numbers.text == "3":
				beat()
			$scale/numbers.text = "2"
		elif $eventTimer.time_left < 0.5 * $eventTimer.wait_time and $eventTimer.time_left > 0.25 * $eventTimer.wait_time:
			if $scale/numbers.text == "2":
				beat()
			$scale/numbers.text = "1"
		elif $eventTimer.time_left < 0.25 * $eventTimer.wait_time and $eventTimer.time_left > 0 * $eventTimer.wait_time:
			if $scale/numbers.text == "1":
				beat()
			$scale/numbers.text = "GO"
		
		var totalInCurrentEvents = 0
		for i in events:
			if i in currentEvents:
				totalInCurrentEvents += 1
		if totalInCurrentEvents == events.size():
			eventable = false
	
	
func spawnEvent():
	if eventable:
		await get_tree().create_timer(0.3).timeout
		var node = getRandomEvent()
		if node != null:
			node = node.instantiate()
			add_child(node)
			$icon.global_position.x = 1259.0
			$blackBar.mesh.size.y = 0
		
			var openTween = get_tree().create_tween()
			openTween.tween_property($blackBar.mesh, "size:y", 120, 0.18).set_ease(Tween.EASE_OUT)
			await openTween.finished
			await get_tree().create_timer(0.15).timeout
			var iconTween1 = get_tree().create_tween()
			iconTween1.tween_property($icon, "global_position:x", 1152/2, 0.4).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_EXPO)
			await iconTween1.finished
			await get_tree().create_timer(1.6).timeout
			var iconTween2 = get_tree().create_tween()
			iconTween2.tween_property($icon, "global_position:x", 1152 - 1259.0, 0.4).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_EXPO)
			await iconTween2.finished
			$icon/RichTextLabel.text = ""
			await get_tree().create_timer(0.15).timeout
			var closeTween = get_tree().create_tween()
			closeTween.tween_property($blackBar.mesh, "size:y", 0, 0.18).set_ease(Tween.EASE_OUT)
			
			node.animationDone()

func getRandomEvent():
	if eventable:
		
		var available = []
		for i in events:
			if not (i in currentEvents) and not (i in repeatableEvents):
				available.append(i)
		
		var randomEvent
		
		if available.size() == 0:
			randomEvent = repeatableEvents[randi_range(0, repeatableEvents.size() - 1)]
			while randomEvent in currentEvents:
				randomEvent = repeatableEvents[randi_range(0, repeatableEvents.size() - 1)]
		else:
			var chance = randi_range(0, 6)
			if chance == 0:
				randomEvent = repeatableEvents[randi_range(0, repeatableEvents.size() - 1)]
				while randomEvent in currentEvents:
					randomEvent = repeatableEvents[randi_range(0, repeatableEvents.size() - 1)]
			else:
				randomEvent = available[randi_range(0, available.size() - 1)]
		
		if not (randomEvent in repeatableEvents):
			currentEvents.append(randomEvent)
		
		return randomEvent
		
	
	
func startTimer():
	if eventable:
		$eventTimer.start()
		$scale/numbers.text = "3"
		$scale.visible = true
		beat()


func _on_timer_timeout() -> void:
	if eventable:
		$eventTimer.wait_time *= 0.95
		if $eventTimer.wait_time < 1.5:
			$eventTimer.wait_time = 1.5
		spawnEvent()
		var tween = get_tree().create_tween()
		tween.tween_property($scale, "scale", Vector2(0, 0), 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)
		await tween.finished
		$scale.visible = false
	

func beat():
	if eventable:
		if $scale.visible:
			$beep.play()
			$scale.scale = Vector2(1.25, 1.25)
			var tween = get_tree().create_tween()
			tween.tween_property($scale, "scale", Vector2(1, 1), 0.2).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_BACK)


func coinCollected():
	if Globals.coinCount == 5 or Globals.coinCount == 20 or Globals.coinCount == 50 or Globals.coinCount == 100 or Globals.coinCount == 102 or Globals.coinCount == 137:
		if announcer:
			announcer.arrive()
		if Globals.coinCount == 5:
			startTimer()
