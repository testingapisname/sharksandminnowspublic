extends Node


var next_level = null

const FADE_IN_TIME := 0.5
const FADE_OUT_TIME := 5.5

onready var screen_fader: TextureRect = $FadeLayer/ScreenFader
onready var current_level = $GrassLevel
onready var anim = $AnimationPlayer


func _ready() -> void:
	screen_fader.fade_out()
	screen_fader.fade_in()
	current_level.connect("level_changed", self, "handle_level_changed")
	#print(current_level)
	#current_level.play_loaded_sound()


func handle_level_changed(current_level_name: String):
	var next_level_name: String
	print(current_level_name)
	match current_level_name:
		"mainmenu":
			next_level_name = "Desert"
		"grass":
			next_level_name = "MainMenu"
		"desert":
			next_level_name = "Grass"
		_:
			next_level_name = "MainMenu"

	next_level = load("res://" + next_level_name + "Level.tscn").instance()
	#next_level.layer = -2
	add_child(next_level)
	next_level.connect("level_changed", self, "handle_level_changed")
	#anim.play("fade_in")
	transfer_data_between_scenes(current_level, next_level)
	current_level.cleanup()
	current_level = next_level
	next_level = null


func transfer_data_between_scenes(old_scene, new_scene):
	new_scene.load_level_parameters(old_scene.level_parameters)


func _on_AnimationPlayer_animation_finished(anim_name: String) -> void:
	match anim_name:
		"fade_in":
			current_level.cleanup()
			current_level = next_level
			#print(get_tree().get_current_scene().get_name())
			#print(current_level)
			#$OverlayLayer.layer = 1 This moves the overlayer layer to the front of the screen.
#			current_level.layer = 1
			next_level = null
			#anim.play("fade_out")
		"fade_out":
			return
