extends KinematicBody2D

# Player stats
var speed = 500
var friction = 0.005
var acceleration = 0.1
var velocity = Vector2.ZERO
var seconds: int = 0
var minutes: int = 0
var timer
var time

# Attack variables
var attack_cooldown_time = 1000
var next_attack_time = 0
var attack_damage = 90

var stats = SharkStats.health

# Player movement speed
export var boostTimer = 10000000
var last_direction = Vector2(0, 1)
var attack_playing = false

onready var screen_fader: TextureRect = $FadeLayer/ScreenFader

signal player_stats_changed
signal get_player


func _ready():
	#stats.connect("no_health", self, "queue_free")
	print("Ready Shark Minnow Count" + str(Level.level_parameters.minnow_count))
	$MinnowCountLabel.text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
	emit_signal("player_stats_changed", self)
	timer = Timer.new()
	timer.connect("timeout",self,"_on_timer_Timeout")
	timer.set_wait_time(1)
	timer.set_one_shot(false)
	add_child(timer)
	timer.start()
	print(timer)

func _process(delta):
	if Level.level_parameters.minnow_count == 0:
		time = str(minutes) + ":" + str(seconds)
		Level.level_parameters.fastestTimes.append(time)
	if Level.level_parameters.up == 0:
		$MinnowCountLabel.text = "Minnow Count: " + str(Level.level_parameters.minnow_count)

func _on_timer_Timeout():
	seconds += 1
	if seconds == 60:
		seconds = 0
		minutes += 1
	if minutes == 60:
		minutes  = 0
	if get_node("/root/Main/SceneSwitcher/MainMenuLevel/TileMap"):
		get_node("/root/Main/SceneSwitcher/MainMenuLevel/SharkPlayer/CountDownLabel").set_text("Time: " + str(minutes, " : ", str(seconds).pad_zeros(2)))
	#if get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/TileMap"):
	if get_parent().get_node("TileMap"):
		#print("here")
		get_parent().get_node("SharkPlayer/CountDownLabel").set_text("Time: " + str(minutes, " : ", str(seconds).pad_zeros(2)))#get_node("/root/Main/SceneSwitcher/MainMenuLevelUp/SharkPlayer/CountDownLabel").set_text("Time: " + str(minutes, " : ", str(seconds).pad_zeros(2)))



func _physics_process(_delta):
	# Get player input
	var direction: Vector2
	
	var input_velocity = Vector2.ZERO
	# Check input for "desired" velocity
	if Input.is_action_pressed("ui_right"):
		input_velocity.x += 1
	if Input.is_action_pressed("ui_left"):
		input_velocity.x -= 1
	if Input.is_action_pressed("ui_down"):
		input_velocity.y += 1
	if Input.is_action_pressed("ui_up"):
		input_velocity.y -= 1
	input_velocity = input_velocity.normalized() * speed

	# If there's input, accelerate to the input velocity
	if input_velocity.length() > 0:
		velocity = velocity.linear_interpolate(input_velocity, acceleration)
	else:
		# If there's no input, slow down to (0, 0)
		velocity = velocity.linear_interpolate(Vector2.ZERO, friction)
	velocity = move_and_slide(velocity)
	
	direction.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direction.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
		
	# If input is digital, normalize it for diagonal movemeadnt
	if abs(direction.x) == 1 and abs(direction.y) == 1:
		direction = direction.normalized()
		
	# Apply movement
	#var movement = speed * direction * delta
	if attack_playing:
		speed = 5 + speed
	else:
		speed = 500
#	move_and_collide(movement)
	# Animate player based on direction
	# Animate player based on direction
	# Turn RayCast2D toward movement direction
	if direction != Vector2.ZERO:
		$RayCast2D.cast_to = direction.normalized() * 8
	if not attack_playing:
		animates_player(direction)

func animates_player(direction: Vector2):
	if direction != Vector2.ZERO:
		# update last_direction
		last_direction = 0.5 * last_direction + 0.5 * direction
		
		# Choose walk animation based on movement direction
		var animation = get_animation_direction(last_direction) + "_walk"
		
		# Play the walk animation
		$AnimatedSprite.play(animation)
	else:
		# Choose idle animation based on last movement direction and play it
		var animation = get_animation_direction(last_direction) + "_idle"
		$AnimatedSprite.frames.set_animation_speed(animation, 2 + 8 * direction.length())
		$AnimatedSprite.play(animation)

func get_animation_direction(direction: Vector2):
	var norm_direction = direction.normalized()
	if norm_direction.y >= 0.707:
		return "down"
	elif norm_direction.y <= -0.707:
		return "up"
	elif norm_direction.x <= -0.707:
		return "left"
	elif norm_direction.x >= 0.707:
		return "right"
	return "down"
	
func _input(event):
	if event.is_action_pressed("attack"):
	# Check if player can attack
		$SharkBite.play()
		var now = OS.get_ticks_msec()
		if now >= next_attack_time:
		# What's the target?
			var target = $RayCast2D.get_collider()
			print(target)
			if target != null:
				if target.name.find("Minnow") >= 0:
					target.hit(attack_damage)
			# Play attack animation
			attack_playing = true
			var animation = get_animation_direction(last_direction) + "_attack"
			$AnimatedSprite.play(animation)
		# Add cooldown time to current time
			next_attack_time = now + attack_cooldown_time
		else:
			attack_playing = false
	if event.is_action_pressed("pause"):
		get_tree().paused = true
		$PauseScene.show()

func hit(damage):
	return

func _on_AnimatedSprite_animation_finished():
	attack_playing = false
	$Swimming.play()
	
func get_player():
	print("Playing")
	return $"."
