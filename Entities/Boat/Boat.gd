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

# Minnow stats
var health = 3
var health_max = 1
var health_regeneration = 0

# Attack variables
var attack_damage = 1
var attack_cooldown_time = 3000	 # 3 seconds in milliseconds
var last_attack_time = 0
var round_direction = 0	 # Use this to control vertical movement; 0 = down, 1 = up

var timer
var time
var seconds: int = 0
var minutes: int = 0

func _ready():
	player = get_parent().get_node_or_null("SharkPlayer")
	
	rng.randomize()
	rng1.randomize()

	timer = Timer.new()
	timer.connect("timeout", Callable(self, "_on_timer_timeout"))
	timer.set_wait_time(1)
	timer.set_one_shot(false)
	add_child(timer)
	timer.start()
	#print("Timer started")
	#if true:
		#print("true")

func _on_timer_timeout():
	player = get_parent().get_node_or_null("SharkPlayer")
	rng.randomize()
	rng1.randomize()

func moveBoatLeftandRight(delta):
	#print("Start moveBoatLeftandRight")
	var movement = direction * speed * delta
	var collision = move_and_collide(movement)

	# Check if a collision occurred
	if collision:
		print("Collision detected")
		var collider = collision.get_collider()	 # Use get_collider() to access the collider

		if collider and collider.name == "SharkPlayer":
			print("Player Hit")
			
			# Only apply damage if cooldown has passed
			var current_time = Time.get_ticks_msec()  # Correct usage of OS.get_ticks_msec()
			if current_time - last_attack_time >= attack_cooldown_time:
				# Check if the 'hit' method exists on the SharkPlayer node
				if collider.has_method("hit"):
					hit(attack_damage)	 # Apply damage to the player
					last_attack_time = current_time	 # Reset cooldown timer
				else:
					print("SharkPlayer does not have a 'hit' method")
			
			# Bounce off the SharkPlayer using the collision normal
			var normal = collision.get_normal()	 # Correct: get the normal from the collision
			direction = direction.bounce(normal)  # Bounce the direction vector off the collision normal
			
			# Add a random countdown to simulate bounce delay
			bounce_countdown = rng.randi_range(2, 5)
		else:
			print("Collided with: ", collider.name if collider else "Unknown")

	# Animate the monster based on direction if no other animation is playing
	if not other_animation_playing:
		animates_monster(direction)


	# Animate the monster based on direction if no other animation is playing
	if not other_animation_playing:
		animates_monster(direction)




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
	if true:
		print(true)
		
func arise():
	other_animation_playing = true
	$AnimatedSprite2D.play("birth")

func _on_AnimatedSprite_animation_finished():
	# If the birth animation ends, switch to idle
	if $AnimatedSprite2D.animation == "birth":
		$AnimatedSprite2D.animation = "down_idle"
		$Timer.start()

	# If the death animation ends, do something (e.g., level progression)
	elif $AnimatedSprite2D.animation == "death":
		pass

	other_animation_playing = false

func _getLevelName():
	if get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevel/MinnowCountLabel"):
		return "Level 1 - "
	if get_node_or_null("/root/Main/SceneSwitcher/MainMenuLevelUp/MinnowCountLabel"):
		return "Level 2 - "

func _process(delta):
	# Regenerates health
	health = min(health + health_regeneration * delta, health_max)
	moveBoatLeftandRight(delta)

	# Check if Skeleton can attack
	var now = Time.get_ticks_msec()  # Correct usage of OS.get_ticks_msec()
	if now:	 # Use current time for cooldown logic
		var target = $RayCast2D.get_collider()
		if target != null and target.name == "SharkPlayer":
			other_animation_playing = true
			var animation = get_animation_direction(last_direction) + "_attack"
			$AnimatedSprite2D.play(animation)
			last_attack_time = now

func hit(damage):
	SharkStats.health -= damage
	if SharkStats.health > 0:
		pass  # Handle hit logic
	else:
		pass  # Handle death logic

func _on_AnimatedSprite_frame_changed():
	# Handle attack animations frame changes
	if $AnimatedSprite2D.animation.ends_with("_attack"):
		var boat = $"."	 # Access boat object
		var target = $RayCast2D.get_collider()
		if target != null and target.name == "SharkPlayer":
			boat.hit(attack_damage)
