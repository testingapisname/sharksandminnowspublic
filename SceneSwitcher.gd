extends Node


var next_level = null

const FADE_IN_TIME := 0.5
const FADE_OUT_TIME := 5.5

@onready var screen_fader: TextureRect = $FadeLayer/ScreenFader
@onready var current_level = $GrassLevel
@onready var anim = $AnimationPlayer
var myString = "This thing"


func _ready() -> void:
	print(myString)
	screen_fader.fade_out()
	screen_fader.fade_in()
	#print(current_level)
	current_level.connect("level_changed", Callable(self, "handle_level_changed"))
	#print("Level Connected")

func handle_level_changed(current_level_name: String):
	var next_level_name: String
	print("Line 25" + current_level_name)
	print("Line 26 " + str(Level.level_parameters.currentLevel))
	#Level.level_parameters.currentLevel += 1

	match current_level_name:
		"mainmenu":
			next_level_name = "Desert"
		"GrassLevel":
			#print(current_level_name)
			print("GrassLevel")
			#Level.level_parameters.currentLevel += 1
			next_level_name = "One"
			Level.level_parameters.currentLevel = 1
			SharkStats.health = 10
		#	print(next_level_name)
		"desert":
			next_level_name = "Grass"
			SharkStats.health = 10
		"MainMenuLevel":
			next_level_name = "MainMenuLevelUp"
			SharkStats.health = 10
		#	print(next_level_name)
		"HighScoreScreen":
			next_level_name = "HighScoreScreen"
			SharkStats.health = 10
			if Level.level_parameters.score == 0:
				next_level_name = "Grass"
				Level.level_parameters.score = 1
		"levelSelect":
			next_level_name = "levelSelect"
			SharkStats.health = 10
		"OneLevel":
		#	print(current_level_name)
		#	print("level garbage")
			Level.level_parameters.currentLevel += 1
			next_level_name = "Two"
			SharkStats.health = 10
		#	print(next_level_name)
		"TwoLevel":
			print("Two Level: " + str(current_level_name))
		#	print("level garbage")
			Level.level_parameters.currentLevel = Level.level_parameters.currentLevel + 1
			next_level_name = "Three"
			SharkStats.health = 10
		#	print(next_level_name)
		"ThreeLevel":
			print("Three Level: " + str(current_level_name))
		#	print("level garbage")
			Level.level_parameters.currentLevel += 1
			next_level_name = "Fourth"
			SharkStats.health = 10
		#	print(next_level_name)
		_:
			#print(current_level_name)
			print("No level name found garbage")
			#Level.level_parameters.currentLevel += 1
			next_level_name = "One"
			Level.level_parameters.currentLevel = 1
			SharkStats.health = 10
		#	print(next_level_name)



	screen_fader.fade_out()
	screen_fader.fade_in()
	#print(next_level_name)
	next_level = load("res://" + next_level_name + "Level.tscn").instantiate()
	print("Next Level 77 "+ str(next_level))
	add_child(next_level)
	next_level.connect("level_changed", Callable(self, "handle_level_changed"))
	transfer_data_between_scenes(current_level, next_level)
	current_level.cleanup()
	current_level = next_level
	next_level = null

func transfer_data_between_scenes(old_scene, new_scene):
	new_scene.load_level_parameters(old_scene.level_parameters)
