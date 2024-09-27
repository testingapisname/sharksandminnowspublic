extends CharacterBody2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
# Node references
var player

# Minnow class properties
var minnow_name: String = "Minnow"  # Set a default name

# Random number generator
var rng = RandomNumberGenerator.new()
var rng1 = RandomNumberGenerator.new()

signal get_player

# Movement variables
@export var speed = 100
var direction : Vector2
var last_direction = Vector2(0, 1)
var bounce_countdown = 0
var other_animation_playing = false
var minnowCountLabel
# Called when the node enters the scene tree for the first time.

# Minnow stats
var health = 1
var health_max = 1
var health_regeneration = 0
# Attack variables
var attack_damage = 10
var attack_cooldown_time = 1500
var next_attack_time = 0
var round_direction = 0 #Use this to get the minnows to go up or down. 0 = down / 1 = up

var timer
var time
var seconds: int = 0
var minutes: int = 0
var pureSeconds: int = 0

signal death()


func _ready():
	self.name = minnow_name
	print("Current Scene Tree:")
	print_scene_tree(get_tree().get_current_scene())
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

func print_scene_tree(node, indent = ""):  # Renamed function
	print(indent + node.name)
	for child in node.get_children():
		print_scene_tree(child, indent + "  ")

func _on_Timer_timeout():
	# Check if the player exists, and if not, try to find it
	if !player:
		print("Searching for SharkPlayer at path: SceneSwitcher/TestLevel/SharkPlayer")
		player = get_node_or_null("../SharkPlayer")
		if !player:
			print("Minnow: Player not found, continuing to search...")
			# Just return instead of deleting the minnow
		else:
			print("Player found")

	
	rng.randomize()
	rng1.randomize()
	var random_vector = Vector2(rng.randf(), rng1.randf())
	
	# Get the current scene name for potential future logic (currently unused)
	var current_scene = get_tree().get_current_scene().get_name()
	#print("Current scene: " + str(current_scene))
	
	# Calculate player's relative position to the minnow
	var player_relative_position = player.position - position
	var player_distance = player_relative_position.length()
	
	# If the player is very close (<= 16), face the player but don't move
	if player_distance <= 16:
		direction = Vector2.ZERO + random_vector
		last_direction = -player_relative_position.normalized() + random_vector
	#	print("Player is very close, facing but not moving.")
	
	# If player is within range (<= 100) and not in bounce cooldown, move toward player
	elif player_distance <= 100 and bounce_countdown == 0:
		direction = -player_relative_position.normalized() + random_vector
		#print("Player is nearby, moving towards them.")
	
	# If player is far, apply random movement logic (with random chance to stay still)
	elif bounce_countdown == 0:
		var random_number = rng1.randf_range(0, 1)
		if random_number < 0.05:
			direction = Vector2.ZERO + random_vector
		#	print("Staying still (random chance).")
		else:
			random_vector = Vector2(rng.randf(), rng1.randf())
			direction = Vector2.DOWN.rotated(0) + random_vector
			#print("Moving randomly downwards.")
	
	# Handle bounce cooldown
	if bounce_countdown > 0:
		bounce_countdown -= 1
	#	print("Bounce countdown: " + str(bounce_countdown))

func _on_timer_Timeout():
	pureSeconds +=1
	seconds += 1
	if seconds == 60:
		seconds = 0
		minutes += 1
	if minutes == 60:
		minutes  = 0

#var velocity := Vector2.ZERO  # Declare a velocity variable

func _physics_process(delta):
	if direction == Vector2.ZERO:
		direction = get_random_direction()
	# Calculate the movement vector based on direction and speed
	velocity = direction.normalized() * speed
	# Move and check for collisions using move_and_slide
	move_and_slide()  # Call without arguments
	# Check for collisions using get_slide_collision_count() and get_slide_collision()
	var slide_count = get_slide_collision_count()
	#print(slide_count)
	if slide_count > 0:  # Only proceed if there are collisions
		for i in range(slide_count):
			var collision = get_slide_collision(i)
			
			# Check if collision is valid and has a collider
			if collision and collision.get_collider():
				#print("Collided with: ", collision.get_collider())
				if collision.get(name) != "Player":
					# Adjust direction when bouncing off a non-player object
					direction = direction.rotated(rng.randf_range(PI / 4, PI / 2))
					bounce_countdown = rng.randi_range(2, 5)
			else:
				print("Invalid collision object at index: ", i)
	if not other_animation_playing:
		animates_monster(direction)
	# Turn RayCast2D toward movement direction
	if direction != Vector2.ZERO:
		$RayCast2D.target_position = direction.normalized() * 16

func get_random_direction() -> Vector2:
	return Vector2(rng.randf_range(-1, 1), rng.randf_range(-1, 1)).normalized()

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
	#print("Line 146 animate_monster: " + $AnimatedSprite.animation)
	#print("animates_monster func start")
	if direction != Vector2.ZERO:
		#print("animates_monster first if")
		last_direction = direction
		
		# Choose walk animation based on movement direction
		var animation = get_animation_direction(last_direction) + "_walk"
		
		# Play the walk animation
		$AnimatedSprite2D.play(animation)
	else:
		#print("animates_monster else")
		# Choose idle animation based on last movement direction and play it
		var animation = get_animation_direction(last_direction) + "_idle"
		$AnimatedSprite2D.play(animation)
		
func arise():
	other_animation_playing = true
	$AnimatedSprite2D.play("birth")

func _on_AnimatedSprite_animation_finished():
	#print("BEGIN _on_AnimatedSprite_animation_finished()")
	#print("Animation Finished " + str($AnimatedSprite2D.animation))
	if $AnimatedSprite2D.animation == "birth":
		$AnimatedSprite2D.animation = "down_idle"
		$Timer.start()
	elif $AnimatedSprite2D.animation == "death":
		#print(Level.level_parameters.minnow_count)
		print("Minnow Died")
		if Level.level_parameters.minnow_count == 1:
			print("Minnow Count should go to 0")
			if seconds < 10:
				time = str(minutes) + ":0" + str(seconds)
			if minutes < 10:
				time = "0" + str(minutes) + ":" + str(seconds)
			if minutes < 10 and seconds < 10:
				time = "0" + str(minutes) + ":0" + str(seconds)
			else:
				time = str(minutes) + ":" + str(seconds)
			#print(get_tree())
			time = get_level() + " " + time
			#Level.level_parameters.fastestTimes.append(time)
			Level.level_parameters.fastestTimes[get_level()].append(pureSeconds)
		Level.level_parameters.minnow_count = Level.level_parameters.minnow_count - 1
		minnowCountLabel = get_parent().get_node("SharkPlayer/MinnowCountLabel")
		minnowCountLabel.text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
		print("Before delete self")
		get_tree().queue_delete(self)
	other_animation_playing = false


func get_level():
	print("Current Level Parameter: " + str(Level.level_parameters.currentLevel))
	if Level.level_parameters.currentLevel == 1:
		return "Level One"
	if Level.level_parameters.currentLevel == 2:
		return "Level Two"
	if Level.level_parameters.currentLevel == 3:
		print("Is it ever 3")
		return "Level Three"
	if Level.level_parameters.currentLevel == 4:
		print("Is it ever 5")
		return "Level Four"
	else:
		Level.level_parameters.currentLevel = 1
		return "Level One"

func _process(delta):
	# Regenerates health
	health = min(health + health_regeneration * delta, health_max)
	# Check if Skeleton can attack
	var now = Time.get_ticks_msec()
	if now >= next_attack_time:
		# What's the target?
		var target = $RayCast2D.get_collider()
		if target != null and target.name == "Player" and player.health > 0:
			# Play attack animation
			other_animation_playing = true
			var animation = get_animation_direction(last_direction) + "_attack"
			print(animation)
			$AnimatedSprite2D.play(animation)
			# Add cooldown time to current time
			next_attack_time = now + attack_cooldown_time

func hit(damage):
	#$AnimationPlayer.play("DeadMinnow")
	print("Health before damage: ")
	print(health)
	health -= damage
	print("Health After Damage: ")
	print(health)
	if health > 0:
		$AnimationPlayer.play("hit")
	else:
		$AnimationPlayer.play("hit")
		$Timer.stop()
		direction = Vector2.ZERO
		print("Before process false")
		set_process(false)
		print("After process false")
		other_animation_playing = true
		$AnimatedSprite2D.play("death")
		print("After death before signal")
		print("This is the last print AnimatedSprite2D.animation: " + $AnimatedSprite2D.animation)
		emit_signal("death")

func _on_AnimatedSprite_frame_changed():
	if $AnimatedSprite2D.animation.ends_with("_attack") and $AnimatedSprite2D.frame == 1:
		print("No way")
		var target = $RayCast2D.get_collider()
		if target != null and target.name == "Player" and player.health > 0:
			player.hit(attack_damage)


func _on_animated_sprite_2d_animation_finished() -> void:
	pass # Replace with function body.
