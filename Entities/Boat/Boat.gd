extends CharacterBody2D
var player

# Random number generator
var rng = RandomNumberGenerator.new()
var rng1 = RandomNumberGenerator.new()
var collisionLeft = 1


# Movement variables
@export var speed = 100
var direction : Vector2
var last_direction = Vector2(0, 1)
var bounce_countdown = 0
var other_animation_playing = false
# Called when the node enters the scene tree for the first time.
var i = 0
# Minnow stats
var health = 3
var health_max = 1
var health_regeneration = 0
# Attack variables
var attack_damage = 1
var attack_cooldown_time = 0
var next_attack_time = 0
var round_direction = 0 #Use this to get the minnows to go up or down. 0 = down / 1 = up

var timer
var time
var seconds: int = 0
var minutes: int = 0


func _ready():
	var getSceneChild = get_tree().get_current_scene().get_child(0).get_name()#get_tree().get_current_scene().get_child(2).get_name()
	match getSceneChild:
		"Root":
			var _current_scene = str(get_tree().get_current_scene().get_name())
			player = get_tree().root.get_node_or_null("/root/MainMenu/Root/Player")
		"upScene":
			var _current_scene = str(get_tree().get_current_scene().get_name())
			player = get_tree().root.get_node_or_null("/root/MainMenu/upScene/Player")
		_:
			var _current_scene = str(get_tree().get_current_scene().get_name())
		#	player = get_tree().root.get_node("/root/MainMenu/"+str(getSceneChild)+"/SharkPlayer")
	rng.randomize()
	rng1.randomize()
	rng.randf_range(0,10)
	rng1.randf_range(0,10)
	var randomVector = Vector2(rng.randf(),rng1.randf())
	
	timer = Timer.new()
	timer.connect("timeout", Callable(self, "_on_timer_Timeout"))
	timer.set_wait_time(1)
	timer.set_one_shot(false)
	add_child(timer)
	timer.start()
	$Timer.start()
	print("Timer Start")

func _on_Timer_timeout():
	#print("I exist")
	player = get_parent().get_node_or_null("SharkPlayer")
	var current_sceneChild = str(get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevel"))
	#print("Current Scene Child in Minnow: " + str(current_sceneChild))
	rng.randomize()
	rng1.randomize()
	#var randomVector = Vector2(rng.randf(),rng1.randf())
	var randomVector = Vector2(-10, 0)
	if !get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevel"):
		#print("!Current Scene Child in Minnow: " + str(current_sceneChild))
		current_sceneChild = str(get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevelUp"))
	var current_scene = str(get_tree().get_current_scene().get_name())
	var boat = $"."
#	print("What about here")
	if Level.level_parameters.currentLevel == 1:
		
			#player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer")
			#if !player:
		#		print("Shark Up Player")
			#	player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer")
	#		print("Player: ")
			#print("Boat Movement")
		var player_relative_position = player.position - position
		if player_relative_position.length() <= 16:
				# If player is near, don't move but turn toward it
			direction = Vector2.ZERO# + randomVector
			last_direction = player_relative_position.normalized()# + randomVector
		elif player_relative_position.length() <= 100 and bounce_countdown == 0:
			# If player is within range, move toward it
			direction = player_relative_position.normalized() + randomVector
		elif bounce_countdown == 0:
				# If player is too far, randomly decide whether to stand still or where to move
				#var random_number = rng.randf()
			var random_number = rng1.randf_range(0,1) #forces the if below to make all minnows swim down. need to set line for safety then flip them to go up
			if random_number < 0.05:
				direction = Vector2.ZERO + randomVector
			elif random_number < 0.1:
				rng1.randomize()
				rng1.randf()
				rng.randomize()
				rng.randf()
				#randomVector.y = rng1.randf()
				#randomVector.x = rng.randf()
				#direction = Vector2.DOWN.rotated(0) + randomVector
	#elif Level.level_parameters.score == 1:
	#	print("Test")
	else:
	#	print(get_tree().root.get_path())
		#player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer")
		if !player:
			player = get_tree().root.get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer")
	#	player = get_parent().get_node("SharkPlayer")
		var player_relative_position = player.position - position
		if player_relative_position.length() <= 16:
			# If player is near, don't move but turn toward it
			direction = Vector2.ZERO# + randomVector
			last_direction = player_relative_position.normalized() + randomVector
		elif player_relative_position.length() <= 100 and bounce_countdown == 0:
		# If player is within range, move toward it
			direction = player_relative_position.normalized() + randomVector
		elif bounce_countdown == 0:
			# If player is too far, randomly decide whether to stand still or where to move
			#var random_number = rng.randf()
			var random_number = rng1.randf_range(0,1) #forces the if below to make all minnows swim down. need to set line for safety then flip them to go up
			if random_number < 0.05:
				direction = Vector2.ZERO + randomVector
			elif random_number < 0.1:
				rng1.randomize()
				rng1.randf()
				rng.randomize()
				rng.randf()
				#randomVector.y = rng1.randf()
				#randomVector.x = rng.randf()
				#direction = Vector2.UP.rotated(0) + randomVector
				#direction = Vector2.DOWN.rotated(rng.randf() * 2 * PI)
	
	# Update bounce countdown
		if bounce_countdown > 0:
			bounce_countdown = bounce_countdown - 1
			
	#if !player:
		#self.queue_free()
			
func _on_timer_Timeout():
	seconds += 1
	if seconds == 60:
		seconds = 0
		minutes += 1
	if minutes == 60:
		minutes  = 0
	#print("timer timeout")

func _physics_process(delta):
	moveBoatLeftandRight(delta)

func moveBoatLeftandRight(delta):
	var movement = direction * speed * delta
	var slide_count = get_slide_collision_count()
	move_and_slide()
	if slide_count > 0:  # Only proceed if there are collisions
		for i in range(slide_count):
			var collision = get_slide_collision(i)
			
			# Check if collision is valid and has a collider
			if collision and collision.get_collider():
				#print("Collided with: ", collision.get_collider())
				if collision.get(name) == "Player":
					# Adjust direction when bouncing off a non-player object
					var vectorRight = Vector2(10, 0)
					direction = Vector2.ZERO + vectorRight
					bounce_countdown = rng.randi_range(2, 5)
					collisionLeft = 0
			else:
				print("Invalid collision object at index: ", i)
	# Turn RayCast2D toward movement direction
	if direction != Vector2.ZERO:
		$RayCast2D.target_position = direction.normalized() * 16
		
	if not other_animation_playing:
		animates_monster(direction)
	# Turn RayCast2D toward movement direction
	if direction != Vector2.ZERO:
		return

func get_animation_direction(direction):
	var _norm_direction = direction.normalized()
	if _norm_direction.y >= 0.707:
		return "down"
	elif _norm_direction.y <= -0.707:
		return "up"
	elif _norm_direction.x <= -0.707:
		return "left"
	elif _norm_direction.x >= 0.707:
		return "right"
	return "down"

func animates_monster(direction):
	if direction != Vector2.ZERO:
		last_direction = direction
		
		# Choose walk animation based on movement direction
		var animation = get_animation_direction(last_direction) + "_walk"
		
		# Play the walk animation
		$AnimatedSprite2D.play(animation)
	else:
		# Choose idle animation based on last movement direction and play it
		var animation = get_animation_direction(last_direction) + "_idle"
		$AnimatedSprite2D.play(animation)
		
func arise():
	other_animation_playing = true
	$AnimatedSprite2D.play("birth")

func _on_AnimatedSprite_animation_finished():
	#print($AnimatedSprite.animation)
	if $AnimatedSprite2D.animation == "birth":
		$AnimatedSprite2D.animation = "down_idle"
		$Timer.start()
	elif $AnimatedSprite2D.animation == "death":
		#print(Level.level_parameters.minnow_count)
		if Level.level_parameters.minnow_count == 1:
			time = str(minutes) + ":" + str(seconds)
			#$Timer.start()
		#	print(get_tree())
			#time = _getLevelName() + time
			#Level.level_parameters.fastestTimes.append(time)
		#Level.level_parameters.minnow_count = Level.level_parameters.minnow_count - 
		
	#	get_tree().queue_delete(self)
	other_animation_playing = false


func _getLevelName():
	if get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevel/MinnowCountLabel"):
		return "Level 1 - "
	if get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevelUp/MinnowCountLabel"):
		return "Level 2 - "

func _process(delta):
	# Regenerates health
	health = min(health + health_regeneration * delta, health_max)
	# Check if Skeleton can attack
	var now = Time.get_ticks_msec()
	if now:# >= next_attack_time:
		# What's the target?
		var target = $RayCast2D.get_collider()
		#print("This boat 228: " + str(target))
		if target != null and target.name == "SharkPlayer": #and SharkStats.health > 0:
			# Play attack animation
			#print("This happening")
		#	print(target.name + str(i))
			#i +=1
			other_animation_playing = true
			var animation = get_animation_direction(last_direction) + "_attack"
			$AnimatedSprite2D.play(animation)
			# Add cooldown time to current time
			next_attack_time = now #+ attack_cooldown_time
		#	print("After Target 240")
			
func hit(damage):
	#$AnimationPlayer.play("DeadMinnow")
	#print("SharkStats.health: " + str(SharkStats.health))
#	print("Hit function hit")
	var target = $RayCast2D.get_collider()
	#print(target)
	#if target.name == "SharkPlayer":
	#	print("SharkPlayer Hit")
		#other_animation_playing = false
	SharkStats.health -= damage
	if SharkStats.health > 0:
	#	print("Is this happening????")
		pass
		#$AnimationPlayer.play("hit")
	#	print("Hit")
	else:
		pass
#	else:
	#	$Timer.stop()
		#direction = Vector2.ZERO
	#	set_process(false)
		#other_animation_playing = true
		#$AnimatedSprite.play("death")
		#emit_signal("death")

func _on_AnimatedSprite_frame_changed():
	#print("Boat 266")
	#print($AnimatedSprite.animation)
	if $AnimatedSprite2D.animation.ends_with("_attack"):# and $AnimatedSprite2D.frame == 1:
		var boat = $"."
		var target = $RayCast2D.get_collider()
	#	print(target.name)
		if target != null and target.name == "SharkPlayer":# and SharkStats.health > 0:
		#	print("Hit before Hit")
			pass
			boat.hit(attack_damage)#, target.name)


func _on_Area2D_body_entered(body) -> void:
	var boat = $"."
	#print(body.name)
	if body.name == "SharkPlayer":
		print("Shark Player Node Overlapped this area: " + str(body.name))
		boat.hit(attack_damage)
#	print("a node overlapped this area")
