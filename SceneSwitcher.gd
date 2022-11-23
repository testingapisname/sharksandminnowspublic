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
	add_child(next_level)
	next_level.connect("level_changed", self, "handle_level_changed")
	transfer_data_between_scenes(current_level, next_level)
	current_level.cleanup()
	current_level = next_level
	next_level = null

func transfer_data_between_scenes(old_scene, new_scene):
	new_scene.load_level_parameters(old_scene.level_parameters)
