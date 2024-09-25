extends TextureRect

signal animation_finished

@export var duration_fade_in := 2.5
@export var duration_fade_out := 5.5

var is_playing := false

func _ready():
	# Initialize the modulate color to fully opaque
	modulate = Color(1, 1, 1, 1)

func fade_in() -> void:
	if not is_inside_tree():
		print("Node is not inside the scene tree!")
		return

	is_playing = true
	# Gradually change the alpha value from 0 to 1 over the fade duration
	for i in range(0, 100):
		await get_tree().create_timer(duration_fade_in / 100).timeout
		modulate.a = lerp(0, 1, i / 100.0)  # Linearly interpolate the alpha value

	is_playing = false
	emit_signal("animation_finished")

func fade_out(is_delayed: bool = false) -> void:
	if not is_inside_tree():
		print("Node is not inside the scene tree!")
		return

	is_playing = true
	# Gradually change the alpha value from 1 to 0 over the fade duration
	for i in range(0, 100):
		await get_tree().create_timer(duration_fade_out / 100).timeout
		modulate.a = lerp(1, 0, i / 100.0)  # Linearly interpolate the alpha value

	hide()  # Hide the node after fade-out
	is_playing = false
	emit_signal("animation_finished")
