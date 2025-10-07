extends CharacterBody2D

signal death()

# --- References / state ---
var player: Node = null
var minnow_name: String = "Minnow"

# Movement
@export var speed: float = 100.0
var direction: Vector2 = Vector2.ZERO
var last_direction: Vector2 = Vector2(0, 1)
var bounce_countdown: int = 0
var other_animation_playing: bool = false

# Stats
var health: int = 1
var health_max: int = 1
var health_regeneration: float = 0.0

# Combat
var attack_damage: int = 10
var attack_cooldown_time: int = 1500 # ms
var next_attack_time: int = 0

# Timekeeping
var timer: Timer
var seconds: int = 0
var minutes: int = 0
var pureSeconds: int = 0

# RNG
var rng: RandomNumberGenerator = RandomNumberGenerator.new()
var rng1: RandomNumberGenerator = RandomNumberGenerator.new()

# Safety timer to ensure death cleanup even if the animation/signal fails
var death_safety_timer: Timer = null

func _ready() -> void:
	self.name = minnow_name

	# Main AI timer
	timer = Timer.new()
	timer.wait_time = 1.0
	timer.one_shot = false
	add_child(timer)
	timer.timeout.connect(Callable(self, "_on_timer_timeout"))
	timer.start()

	rng.randomize()
	rng1.randomize()

	# Ensure animation_finished is connected (correctly, with Callable)
	var cb := Callable(self, "_on_AnimatedSprite2D_animation_finished")
	if not $AnimatedSprite2D.animation_finished.is_connected(cb):
		$AnimatedSprite2D.animation_finished.connect(cb)

func _physics_process(delta: float) -> void:
	# Passive regen
	health = min(health + int(health_regeneration * delta), health_max)

	if direction == Vector2.ZERO:
		direction = get_random_direction()

	velocity = direction.normalized() * speed
	move_and_slide()

	var slide_count: int = get_slide_collision_count()
	if slide_count > 0:
		for i in range(slide_count):
			var collision := get_slide_collision(i)
			if collision and collision.get_collider():
				var collider := collision.get_collider()
				if collider is Node and (collider as Node).name != "SharkPlayer":
					direction = direction.rotated(rng.randf_range(PI / 4.0, PI / 2.0))
					bounce_countdown = rng.randi_range(2, 5)

	if not other_animation_playing:
		_anim_update(direction)

	# Aim the RayCast2D in movement direction
	if direction != Vector2.ZERO:
		$RayCast2D.target_position = direction.normalized() * 16.0

	# Simple attack timing (optional, based on raycast)
	var now: int = Time.get_ticks_msec()
	if now >= next_attack_time:
		var target = $RayCast2D.get_collider()
		if target is Node and (target as Node).name == "SharkPlayer" and player != null and "health" in player and player.health > 0:
			other_animation_playing = true
			var anim: String = _dir_to_name(last_direction) + "_attack"
			$AnimatedSprite2D.play(anim)
			next_attack_time = now + attack_cooldown_time

func _on_timer_timeout() -> void:
	# 1) Track elapsed time
	pureSeconds += 1
	seconds += 1
	if seconds >= 60:
		seconds = 0
		minutes += 1
	if minutes >= 60:
		minutes = 0

	# 2) Ensure we have a player reference
	if player == null:
		player = get_node_or_null("../SharkPlayer")
		if player == null:
			return # try next tick

	# 3) Simple AI steering toward/away/random from player
	rng.randomize()
	rng1.randomize()
	var random_vec: Vector2 = Vector2(rng.randf(), rng1.randf())

	var to_player: Vector2 = (player as Node2D).position - position
	var dist: float = to_player.length()

	if dist <= 16.0:
		direction = Vector2.ZERO + random_vec
		last_direction = -to_player.normalized() + random_vec
	elif dist <= 100.0 and bounce_countdown == 0:
		direction = -to_player.normalized() + random_vec
	elif bounce_countdown == 0:
		var stay: float = rng1.randf_range(0.0, 1.0)
		if stay < 0.05:
			direction = Vector2.ZERO + random_vec
		else:
			random_vec = Vector2(rng.randf(), rng1.randf())
			direction = Vector2.DOWN + random_vec

	if bounce_countdown > 0:
		bounce_countdown -= 1

func _anim_update(dir: Vector2) -> void:
	if dir != Vector2.ZERO:
		last_direction = dir
		var anim: String = _dir_to_name(last_direction) + "_walk"
		$AnimatedSprite2D.play(anim)
	else:
		var anim_idle: String = _dir_to_name(last_direction) + "_idle"
		$AnimatedSprite2D.play(anim_idle)

func _dir_to_name(dir: Vector2) -> String:
	var n: Vector2 = dir.normalized()
	if n.y >= 0.707: return "down"
	elif n.y <= -0.707: return "up"
	elif n.x <= -0.707: return "left"
	elif n.x >= 0.707: return "right"
	return "down"

func get_random_direction() -> Vector2:
	return Vector2(rng.randf_range(-1.0, 1.0), rng.randf_range(-1.0, 1.0)).normalized()

func arise() -> void:
	other_animation_playing = true
	$AnimatedSprite2D.play("birth")

func hit(damage: int) -> void:
	print("Minnow HIT, dmg:", damage, " health before:", health)
	health -= damage
	print("Minnow health after:", health)

	if health > 0:
		if has_node("AnimationPlayer"):
			$AnimationPlayer.play("hit")
	else:
		if has_node("AnimationPlayer"):
			$AnimationPlayer.play("hit")
		timer.stop()               # use the created timer, not $Timer
		direction = Vector2.ZERO
		set_process(false)
		other_animation_playing = true
		$AnimatedSprite2D.play("death")
		emit_signal("death")

		# Safety: in case "death" animation or signal doesn't fire, finalize anyway
		if death_safety_timer == null:
			death_safety_timer = Timer.new()
			death_safety_timer.one_shot = true
			death_safety_timer.wait_time = 0.6   # adjust to match your "death" anim length
			add_child(death_safety_timer)
			death_safety_timer.timeout.connect(Callable(self, "_finalize_death"))
		death_safety_timer.start()

func _on_AnimatedSprite2D_animation_finished(anim_name: StringName) -> void:
	# Called by AnimatedSprite2D.animation_finished
	if anim_name == "birth":
		$AnimatedSprite2D.animation = "down_idle"
		timer.start() # resume AI timer
		other_animation_playing = false
		return

	if anim_name == "death":
		_finalize_death()
		return

	# Any other animation ended
	other_animation_playing = false

func _finalize_death() -> void:
	# If already freed, stop
	if !is_inside_tree():
		return

	# If safety timer is running, stop it
	if death_safety_timer and death_safety_timer.is_stopped() == false:
		death_safety_timer.stop()

	# last-minnow bookkeeping
	if Level.level_parameters.minnow_count == 1:
		var level_key: String = _get_level_key()
		if Level.level_parameters.fastestTimes.has(level_key):
			Level.level_parameters.fastestTimes[level_key].append(pureSeconds)

	# Decrement and update UI
	Level.level_parameters.minnow_count -= 1
	var label = get_parent().get_node_or_null("SharkPlayer/MinnowCountLabel")
	if label:
		label.text = "Minnow Count: %d" % Level.level_parameters.minnow_count

	queue_free()

func _get_level_key() -> String:
	var idx: int = int(Level.level_parameters.currentLevel)
	match idx:
		1: return "Level One"
		2: return "Level Two"
		3: return "Level Three"
		4: return "Level Four"
		_:
			Level.level_parameters.currentLevel = 1
			return "Level One"

func _on_AnimatedSprite_frame_changed() -> void:
	# If you're using per-frame bite timing during the attack anim:
	if $AnimatedSprite2D.animation.ends_with("_attack") and $AnimatedSprite2D.frame == 1:
		var target = $RayCast2D.get_collider()
		if target is Node and (target as Node).name == "SharkPlayer" and player != null and "health" in player and player.health > 0:
			player.hit(attack_damage)
