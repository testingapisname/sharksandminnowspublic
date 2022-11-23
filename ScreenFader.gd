extends TextureRect


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
signal animation_finished

export var duration_fade_in := 2.5
export var duration_fade_out := 5.5

var is_playing := false

onready var tween := $Tween

# Called when the node enters the scene tree for the first time.
func _ready():
	tween.connect("tween_completed", self, "_on_Tween_tween_completed")

func fade_in() -> void:
	tween.interpolate_property(
		self,
		"modulate",
		modulate,
		Color.transparent,
		duration_fade_in,
		Tween.TRANS_LINEAR,
		Tween.EASE_OUT
	)
	show()
	tween.start()
	is_playing = true


# Animate from the current modulate color until the node is fully black.
func fade_out(is_delayed: bool = false) -> void:
	tween.interpolate_property(
		self,
		"modulate",
		modulate,
		Color.white,
		duration_fade_out,
		Tween.TRANS_LINEAR,
		Tween.EASE_OUT,
		duration_fade_out if is_delayed else 0.0
	)
	show()
	tween.start()
	is_playing = true


func _on_Tween_tween_completed(_object: Object, _key: NodePath) -> void:
	emit_signal("animation_finished")
	if modulate == Color.transparent:
		hide()
	is_playing = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
