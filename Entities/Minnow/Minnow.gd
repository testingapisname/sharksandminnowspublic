extends KinematicBody2D

# Declare member variables here. Examples:
# var a = 2
# var b = "text"
# Node references
var player

# Random number generator
var rng = RandomNumberGenerator.new()
var rng1 = RandomNumberGenerator.new()

signal get_player

# Movement variables
export var speed = 100
var direction : Vector2
var last_direction = Vector2(0, 1)
var bounce_countdown = 0
var other_animation_playing = false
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


func _ready():
	var getSceneChild = get_tree().get_current_scene().get_child(0).get_name()#get_tree().get_current_scene().get_child(2).get_name()
	match getSceneChild:
		"Root":
			var _current_scene = str(get_tree().get_current_scene().get_name())
			player = get_tree().root.get_node("/root/MainMenu/Root/Player")
		"upScene":
			var _current_scene = str(get_tree().get_current_scene().get_name())
			player = get_tree().root.get_node("/root/MainMenu/upScene/Player")
		_:
			var _current_scene = str(get_tree().get_current_scene().get_name())
		#	player = get_tree().root.get_node("/root/MainMenu/"+str(getSceneChild)+"/SharkPlayer")
	rng.randomize()
	rng1.randomize()
	rng.randf_range(0,10)
	rng1.randf_range(0,10)
	var randomVector = Vector2(rng.randf(),rng1.randf())
	
	timer = Timer.new()
	timer.connect("timeout",self,"_on_timer_Timeout")
	timer.set_wait_time(1)
	timer.set_one_shot(false)
	add_child(timer)
	timer.start()

func _on_Timer_timeout():
	player = get_parent().get_node("SharkPlayer")
	#print(player)
	if !player:
		get_tree().queue_delete(self)
	var current_sceneChild = str(get_node("/root/Main/SceneSwitcher/MainMenuLevel"))
	#print("Current Scene Child in Minnow: " + str(current_sceneChild))
	rng.randomize()
	rng1.randomize()
	var randomVector = Vector2(rng.randf(),rng1.randf())
	#if !get_node("/root/Main/SceneSwitcher/MainMenuLevel"):
		#print("!Current Scene Child in Minnow: " + str(current_sceneChild))
		#current_sceneChild = str(get_node("/root/Main/SceneSwitcher/MainMenuLevelUp"))
	var current_scene = str(get_tree().get_current_scene().get_name())
	if Level.level_parameters.up == 1:
	#		player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer")
			if !player:
				#print("Shark Up Player")
				player = get_parent().get_node("SharkPlayer")#get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer")
			#if player == null:
			#	print("Delete Minnow")
			#	print(self)
			#	get_tree().queue_delete(self)
		#	print(player)
			if player != null:
				var player_relative_position = player.position - position
				if player_relative_position.length() <= 16:
					# If player is near, don't move but turn toward it
					direction = Vector2.ZERO + randomVector
					last_direction = -player_relative_position.normalized() + randomVector
				elif player_relative_position.length() <= 100 and bounce_countdown == 0:
				# If player is within range, move toward it
					direction = -player_relative_position.normalized() + randomVector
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
						randomVector.y = rng1.randf()
						randomVector.x = rng.randf()
						direction = Vector2.DOWN.rotated(0) + randomVector
				else:
					pass
				#	print(get_tree())
				#	print("DELETING MYSELF 1")
				#	get_tree().queue_delete(self)
	#elif Level.level_parameters.score == 1:
	#	print("Test")
	else:
		print(print_tree_pretty())
		player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer")
		if !player:
			player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer")
		if player != null:
			var player_relative_position = player.position - position
			if player_relative_position.length() <= 16:
				# If player is near, don't move but turn toward it
				direction = Vector2.ZERO + randomVector
				last_direction = -player_relative_position.normalized() + randomVector
			elif player_relative_position.length() <= 100 and bounce_countdown == 0:
			# If player is within range, move toward it
				direction = -player_relative_position.normalized() + randomVector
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
					randomVector.y = rng1.randf()
					randomVector.x = rng.randf()
					direction = Vector2.UP.rotated(0) + randomVector
					#direction = Vector2.DOWN.rotated(rng.randf() * 2 * PI)
			else:
				pass
			#	print("DELETING MYSELF 2")
			#	get_tree().queue_delete(self)
	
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

func _physics_process(delta):
	var movement = direction * speed * delta
	
	var collision = move_and_collide(movement)
	
	if collision != null and collision.collider.name != "Player":
		direction = direction.rotated(rng.randf_range(PI/4, PI/2))
		bounce_countdown = rng.randi_range(2, 5)
		
	if not other_animation_playing:
		animates_monster(direction)
	# Turn RayCast2D toward movement direction
	if direction != Vector2.ZERO:
		$RayCast2D.cast_to = direction.normalized() * 16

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
		$AnimatedSprite.play(animation)
	else:
		# Choose idle animation based on last movement direction and play it
		var animation = get_animation_direction(last_direction) + "_idle"
		$AnimatedSprite.play(animation)
		
func arise():
	other_animation_playing = true
	$AnimatedSprite.play("birth")

func _on_AnimatedSprite_animation_finished():
	if $AnimatedSprite.animation == "birth":
		$AnimatedSprite.animation = "down_idle"
		$Timer.start()
	elif $AnimatedSprite.animation == "death":
		#print(Level.level_parameters.minnow_count)
		if Level.level_parameters.minnow_count == 1:
			time = str(minutes) + ":" + str(seconds)
			#print(get_tree())
			time = _getLevelName() + time
			Level.level_parameters.fastestTimes.append(time)
		Level.level_parameters.minnow_count = Level.level_parameters.minnow_count - 1
		if get_node("/root/Main/SceneSwitcher/MainMenuLevel/MinnowCountLabel"):
			#print("Get MainMenu Level Minnow Count Label")
			get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer/MinnowCountLabel").text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
		if get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/MinnowCountLabel"):
			#print("Get MainMenu Up Level Minnow Count Label")
			get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer/MinnowCountLabel").text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
		
		get_tree().queue_delete(self)
	other_animation_playing = false


func _getLevelName():
	if get_node("/root/Main/SceneSwitcher/MainMenuLevel/MinnowCountLabel"):
		return "Level 1 - "
	if get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/MinnowCountLabel"):
		return "Level 2 - "
	else:
		return "Unknown level"

func _process(delta):
	# Regenerates health
	health = min(health + health_regeneration * delta, health_max)
	# Check if Skeleton can attack
	var now = OS.get_ticks_msec()
	if now >= next_attack_time:
		# What's the target?
		var target = $RayCast2D.get_collider()
		if target != null and target.name == "Player" and player.health > 0:
			# Play attack animation
			other_animation_playing = true
			var animation = get_animation_direction(last_direction) + "_attack"
			$AnimatedSprite.play(animation)
			# Add cooldown time to current time
			next_attack_time = now + attack_cooldown_time
func hit(damage):
	$AnimationPlayer.play("DeadMinnow")
	health -= damage
	if health > 0:
		$AnimationPlayer.play("hit")
	else:
		$Timer.stop()
		direction = Vector2.ZERO
		set_process(false)
		other_animation_playing = true
		$AnimatedSprite.play("death")
		emit_signal("death")

func _on_AnimatedSprite_frame_changed():
	if $AnimatedSprite.animation.ends_with("_attack") and $AnimatedSprite.frame == 1:
		var target = $RayCast2D.get_collider()
		if target != null and target.name == "Player" and player.health > 0:
			player.hit(attack_damage)
