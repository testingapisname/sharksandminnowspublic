extends ColorRect

#var simultaneous_scene = preload("res://Main.tscn").instance()

signal level_changed(level_name)
var level_name

func _on_Resume_pressed():
	get_tree().paused = false
	self.visible = !self.visible # Replace with function body.
	

func _input(event):
	if event.is_action_pressed("pause"):
		get_tree().paused = false
		self.visible = !self.visible


func _on_HSlider_value_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), value)
	


func _on_SFXVolumeSlider_value_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), value)


func _on_MusicVolumeSlider_value_changed(value):
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), value)


func _on_MainMenu_pressed():
	get_tree().paused = false
	Level.level_parameters.currentLevel = 0
	get_tree().change_scene_to_file("res://Main.tscn")
	#level_name = "level"
	#print(print_tree_pretty())
	#print("Pressed Change Scene")
	#$ButtonClickedSound.play()
	#$ChangeSceneButton.disabled = true
	#print(level_name)
	#emit_signal("level_changed", level_name)
