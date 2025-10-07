extends CharacterBody2D

# Player stats
@export var speed = 500
@export var friction = 0.005
@export var acceleration = 0.1
var seconds: int = 0
var minutes: int = 0
var timer
var time

var MinnowClass = preload("res://Entities/Minnow/Minnow.gd")

# Attack variables
@export var attack_cooldown_time = 1000
var next_attack_time = 0
var attack_damage = 90

var stats = SharkStats.health

# Player movement speed
@export var boostTimer = 10000000
var last_direction = Vector2(0, 1)
var attack_playing = false

signal player_stats_changed
signal get_player

func _ready():
	print("Ready Shark Minnow Count " + str(Level.level_parameters.minnow_count))
	$MinnowCountLabel.text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
	emit_signal("player_stats_changed", self)
	timer = Timer.new()
	timer.connect("timeout", Callable(self, "_on_timer_Timeout"))
	timer.set_wait_time(1)
	timer.set_one_shot(false)
	add_child(timer)
	timer.start()

func _process(delta):
	if Level.level_parameters.minnow_count == 0:
		time = str(minutes) + ":" + str(seconds)
		Level.level_parameters.fastestTimes[Level.level_parameters.currentLevel] = time  # Store time with level as key
	if Level.level_parameters.currentLevel == 0:
		$MinnowCountLabel.text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
	else:
		$MinnowCountLabel.text = "Minnow Count: " + str(Level.level_parameters.minnow_count)

func _on_timer_Timeout():
	seconds += 1
	if seconds == 60:
		seconds = 0
		minutes += 1
	if minutes == 60:
		minutes = 0
	$CountDownLabel.set_text("Time: " + str(minutes, " : ", str(seconds).pad_zeros(2)))

func _physics_process(delta):
	# Get player input
	var direction: Vector2
	var input_velocity = Vector2.ZERO
	
	# Check input for desired velocity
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
		velocity = velocity.lerp(input_velocity, acceleration)
	else:
		velocity = velocity.lerp(Vector2.ZERO, friction)

	# Apply movement with move_and_slide, which now automatically uses the velocity
	move_and_collide(velocity * delta)

	# Handle direction for RayCast2D (if needed)
	direction.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direction.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")
	
	# If input is digital, normalize it for diagonal movement
	if abs(direction.x) == 1 and abs(direction.y) == 1:
		direction = direction.normalized()

	# Turn RayCast2D toward movement direction
	if direction != Vector2.ZERO:
		$RayCast2D.target_position = direction.normalized() * 40
	
	if not attack_playing:
		animates_player(direction)




func animates_player(direction: Vector2):
	if direction != Vector2.ZERO:
		last_direction = 0.5 * last_direction + 0.5 * direction
		var animation = get_animation_direction(last_direction) + "_walk"
		$AnimatedSprite2D.play(animation, 2 + 8 * direction.length())  # Set animation speed dynamically
	else:
		var animation = get_animation_direction(last_direction) + "_idle"
		$AnimatedSprite2D.play(animation, 1)  # Default speed for idle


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
		$SharkBite.play()
		var now = Time.get_ticks_msec()
		if now >= next_attack_time:
			var target = $RayCast2D.get_collider()
			if target != null and target.name.begins_with("Minnow"):# and target.name == "Minnow":
				print(MinnowClass)
				print("Shark Player 149: " + str(target))
				print(target.get_name())
				target.hit(attack_damage) 
			attack_playing = true
			var animation = get_animation_direction(last_direction) + "_attack"
			$AnimatedSprite2D.play(animation)
			next_attack_time = now + attack_cooldown_time
		else:
			attack_playing = false
	if event.is_action_pressed("pause"):
		get_tree().paused = true
		$PauseScene.show()

func hit(damage):
	print(damage)

func _on_AnimatedSprite_animation_finished():
	attack_playing = false
	if !$Swimming.is_playing():
		$Swimming.play()

func get_player_node():
	print("Playing")
	return $"."  
