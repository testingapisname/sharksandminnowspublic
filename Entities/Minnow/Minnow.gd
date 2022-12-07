extends KinematicBody2D

# Declare member variables here. Examples:
# var a = 2
# var b = "text"
# Node references
var player

# Random number generator
var rng = RandomNumberGenerator.new()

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

#signal death

func _ready():
	#print("Minnow Scene Started _ready")
	#print("Get Tree")
	#print(get_tree())
	#print("Get Tree Root Name")
	#print(get_tree().root.name.find("StartMenu"))
	#print("Get Current Scene Name Child")
	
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
			player = get_tree().root.get_node("/root/MainMenu/"+str(getSceneChild)+"/SharkPlayer")
	#print("Player")
	#print(player)
	#print("Current Scene Name: " + str(get_tree().get_current_scene().get_name()))
	
	rng.randomize()

func _on_Timer_timeout():
	# Calculate the position of the player relative to the skeleton
	#print("Player Position error")
	#print("Position")
	#print(position)
	#print("player position")
	#print(player)
	#var current_sceneChild = str(get_tree().get_current_scene().get_child(1).get_name())
	var current_sceneChild = str(get_node("/root/Main/SceneSwitcher/MainMenuLevel"))
	if !get_node("/root/Main/SceneSwitcher/MainMenuLevel"):
		current_sceneChild = str(get_node("/root/Main/SceneSwitcher/MainMenuLevelUp"))
	var _current_scene = str(get_tree().get_current_scene().get_name())
	#print("This is current_sceneChild: " + str(current_sceneChild))
	#print("This is current_scene: " + str(current_scene))
	#print("On Timer Current_"+current_scene)
	#player = get_tree().root.get_node("/root/MainMenu/upScene/Player")
	#print("Player Loaded")
	#print(player)
	#print("Before Player Used")
	#print(current_scene)
	#print(current_sceneChild)
	
	match current_sceneChild:
		"Root":
		#	print("This is Root on timer in minnow")
			var player_relative_position = player.position - position
		#	print("After Player Position error")
			if player_relative_position.length() <= 16:
				# If player is near, don't move but turn toward it
				direction = Vector2.ZERO
				last_direction = -player_relative_position.normalized()
			elif player_relative_position.length() <= 100 and bounce_countdown == 0:
			# If player is within range, move toward it
				direction = -player_relative_position.normalized()
			elif bounce_countdown == 0:
				# If player is too far, randomly decide whether to stand still or where to move
				#var random_number = rng.randf()
				var random_number = 0.07 #forces the if below to make all minnows swim down. need to set line for safety then flip them to go up
				if random_number < 0.05:
					direction = Vector2.ZERO
				elif random_number < 0.1:
					direction = Vector2.DOWN.rotated(0)
				#direction = Vector2.DOWN.rotated(rng.randf() * 2 * PI)
	
	# Update bounce countdown
			if bounce_countdown > 0:
				bounce_countdown = bounce_countdown - 1
		"upScene":
		#	print("This is upScene on timer in minnow")
			var player_relative_position = player.position - position
		#	print("After Player Position error")
			if player_relative_position.length() <= 16:
				# If player is near, don't move but turn toward it
				direction = Vector2.ZERO
				last_direction = -player_relative_position.normalized()
			elif player_relative_position.length() <= 100 and bounce_countdown == 0:
			# If player is within range, move toward it
				direction = -player_relative_position.normalized()
			elif bounce_countdown == 0:
				# If player is too far, randomly decide whether to stand still or where to move
				#var random_number = rng.randf()
				var random_number = 0.07 #forces the if below to make all minnows swim down. need to set line for safety then flip them to go up
				if random_number < 0.05:
					direction = Vector2.ZERO
				elif random_number < 0.1:
					#print("Is this happening?!@?!?!/")
					direction = Vector2.UP.rotated(0)
				#direction = Vector2.DOWN.rotated(rng.randf() * 2 * PI)
	
	# Update bounce countdown
			if bounce_countdown > 0:
				bounce_countdown = bounce_countdown - 1
		"@upScene@24":
		#	print("This is upScene on timer in minnow")
			player = get_tree().root.get_node("/root/MainMenu/@upScene@24/Player")
			var player_relative_position = player.position - position
		#	print("After Player Position error")
			if player_relative_position.length() <= 16:
				# If player is near, don't move but turn toward it
				direction = Vector2.ZERO
				last_direction = -player_relative_position.normalized()
			elif player_relative_position.length() <= 100 and bounce_countdown == 0:
			# If player is within range, move toward it
				direction = -player_relative_position.normalized()
			elif bounce_countdown == 0:
				# If player is too far, randomly decide whether to stand still or where to move
				#var random_number = rng.randf()
				var random_number = 0.07 #forces the if below to make all minnows swim down. need to set line for safety then flip them to go up
				if random_number < 0.05:
					direction = Vector2.ZERO
				elif random_number < 0.1:
				#	print("Is this happening?!@?!?!/")
					direction = Vector2.UP.rotated(0)
				#direction = Vector2.DOWN.rotated(rng.randf() * 2 * PI)
	
	# Update bounce countdown
			if bounce_countdown > 0:
				bounce_countdown = bounce_countdown - 1
		_:
			#print("This is Garbage on timer in minnow")
			#print("Get Tree")
			#print(get_tree())
			#print("Get Current Scene Name Child")
			#print(get_tree().get_current_scene().get_child(2).get_name())
			#var getSceneChild = get_tree().get_current_scene().get_child(1).get_name()#.get_child().get_name()
			#print(getSceneChild)
			#player = get_tree().root.get_node("/root/MainMenu/Node/Player")
			player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer")
			if !player:
				player = get_tree().root.get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer")
			var player_relative_position = player.position - position
		#	print("After Player Position error")
			if player_relative_position.length() <= 16:
				# If player is near, don't move but turn toward it
				direction = Vector2.ZERO
				last_direction = -player_relative_position.normalized()
			elif player_relative_position.length() <= 100 and bounce_countdown == 0:
			# If player is within range, move toward it
				direction = -player_relative_position.normalized()
			elif bounce_countdown == 0:
				# If player is too far, randomly decide whether to stand still or where to move
				#var random_number = rng.randf()
				var random_number = 0.07 #forces the if below to make all minnows swim down. need to set line for safety then flip them to go up
				if random_number < 0.05:
					direction = Vector2.ZERO
				elif random_number < 0.1:
				#	print("Is this happening?!@?!?!/")
					direction = Vector2.UP.rotated(0)
				#direction = Vector2.DOWN.rotated(rng.randf() * 2 * PI)
	
	# Update bounce countdown
			if bounce_countdown > 0:
				bounce_countdown = bounce_countdown - 1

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
		print(Level.level_parameters.minnow_count)
		Level.level_parameters.minnow_count = Level.level_parameters.minnow_count - 1
		if get_node("/root/Main/SceneSwitcher/MainMenuLevel/MinnowCountLabel"): 
			get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer/MinnowCountLabel").text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
		if get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/MinnowCountLabel"):
			get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer/MinnowCountLabel").text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
		
		get_tree().queue_delete(self)
	other_animation_playing = false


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
