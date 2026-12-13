extends Node2D

# OH BTW MAKE IT SO WHEN YOU FIRST LOAD IN THE ANNOUNCER SAYS SMTH LIKE "WELCOME ONE AND ALL"

var on = false

var timesArrived = -1

var currentSpot = 0

var words0 = ["A little boring, isn't it...", "How about we make it a little more...", "[i]entertaining~[/i]"]
var words1 = ["Hey, look at you go!", "20 coins already!", "At the rate you're going...", "You'll have payed off your debts within-", "...", "oh dear.", "Ah, better not dwell on it.", "Stay strong!"]
var words2 = ["50 coins!", "You're on target to be one of our best performers yet!", "oh right, you have no idea who i am.", "I'm your [i]'Personal Motivator'[/i], basically my job is to encourage you to perform the best you can!", "...", "sorry about the whole 'forcing-you-to-run-around-chashing-coins-while-we-put-you-through-dangerous-events' thing.", "It's all to keep the audience engaged.", "No hard feelings?"]
var words3 = ["100 coins!", "You'll be out of here in no time!", "Once you get out, [font_size=12]maybe try to be smarter with your money~[/font_size]"]
var words4 = ["Oh God, please don't be upset! It was just a joke!", "sorry if you understood, i just didnt want to risk it..", "i know its not your fault youre here.", "if i were in charge...", "...", "forget it.", "good job, blah blah, keep collecting those coins"]
var words5 = ["so, uh, this might be the last time you hear from me for a while.", "they told me to quit speaking to you.", "something about me distracting you from your work.", "whatever, thats not important.", "frankly the amount of debt you're in is absurd.", "like so absurd it would take about 320 years straight to work it off.", "seriously how did you even manage that?", "i mean to be fair, i cant be talking,", "everyone stuck working here is in an insurmountable level of debt,", "but really, youre something unique.","anyway-", "wait, do you even remember why youre here?", "essentially, you waltzed into our casino, bet a substantial amount of money you didnt have, and are now working it off for the foreseeable future.", "but getting back to what i was gonna say," ,"there is no beating the casino.", "i mean i know people say that when they mean its statistically unlikely, ", "but its literally true here.", "they legally own us.", "the morality of which is clearly fucked but, hey, theres nothing we can do about it now-", "so we might as well try have some fun right?", "i mean in a way youre lucky, ", "you have the most 'fun' job we couldve gotten.", "imagine being one of the poor souls mopping the floors till they inevitably kick the bucket.", "but dont spend the rest of your life crying about what sucks about your situation, ", "thatll just make you even more miserable.", "trust me, i supervise lots of people, you can tell when they have accepted it, and honestly it shows.", "so just try to make the most of it.", "i know its easier said than done, i cant sit here and pretend like ive perfected the craft of [i]'not being a sad sack'[/i]", "oh right, sorry i got sidetracked.", "youve heard of the 'glass half full' stuff right?"]
var words6 = ["Sorry about her. Get back to it."]

var dead = false
var dramaticWait = false

@onready var dialogue = $dialogue

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

 	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if $announcerTalking.get_playback_position() > 0.01:
		$announcerTalking.stop()
	if $motivatorTalking.get_playback_position() > 0.01:
		$motivatorTalking.stop()
	
	if not on:
		$dumbassVisibleCharactersThing.stop()
	
	if timesArrived == 5 and not dead and dialogue.visible_characters >= 46 and currentSpot == words5.size() - 1:
		$"../bgMusic".stream_paused = true
		$gunShot.play()
		dialogue.visible_characters = 46
		dead = true
		$dumbassVisibleCharactersThing.stop()
		dramaticWait = true
		await get_tree().create_timer(3).timeout
		dramaticWait = false
		$textBox.play("announcer")
		$dumbassVisibleCharactersThing.start()
		dialogue.visible_characters = 0
		currentSpot = 0
		dialogue.text = words6[currentSpot]
		
	if Input.is_action_just_pressed("continueDialog") and not $"../menu".menuEnabled and not dramaticWait:
		if dialogue.visible_characters < dialogue.get_total_character_count():
			dialogue.visible_characters = dialogue.get_total_character_count()
		else:
			currentSpot += 1
			dialogue.visible_characters = 0
			
			if dialogue.text == words6[0]: # fix the ending one
				if currentSpot >= words6.size():
					on = false
					$"../bgMusic".stream_paused = false
					queue_free()
					
	
	if on and not dead:
		$textBox.visible = true
		dialogue.visible = true
		$black.self_modulate = Color(0.0, 0.0, 0.0, 0.471)
		if timesArrived == 0:
			$textBox.play("announcer")
			if currentSpot >= words0.size():
				on = false
			else:
				dialogue.text = words0[currentSpot]
		elif timesArrived == 1:
			$textBox.play("anon")
			if currentSpot >= words1.size():
				on = false
			else:
				dialogue.text = words1[currentSpot]
		elif timesArrived == 2:
			if currentSpot >= words2.size():
				on = false
			else:
				dialogue.text = words2[currentSpot]
		elif timesArrived == 3:
			if currentSpot >= words3.size():
				on = false
			else:
				dialogue.text = words3[currentSpot]
		elif timesArrived == 4:
			if currentSpot >= words4.size():
				on = false
			else:
				dialogue.text = words4[currentSpot]
		elif timesArrived == 5:
			if currentSpot >= words5.size():
				on = false
			else:
				dialogue.text = words5[currentSpot]
				
		if Input.is_action_just_pressed("closeDialogue") and not $"../menu".menuEnabled:
			on = false
			queue_free()
	elif not dead:
		dialogue.visible = false
		$black.self_modulate = Color(0.0, 0.0, 0.0, 0.0)
		$textBox.visible = false

func arrive():
	$black.visible = true
	timesArrived += 1
	on = true
	currentSpot = 0
	
	dialogue.visible_characters = 0
	$dumbassVisibleCharactersThing.start()

func _on_dumbass_visible_characters_thing_timeout() -> void:
	if dialogue.visible_characters < dialogue.get_total_character_count():
		dialogue.visible_characters += 1
		$dumbassVisibleCharactersThing.start()
		if $textBox.animation == "announcer":
			$announcerTalking.play()
		elif $textBox.animation == "anon":
			$motivatorTalking.play()
