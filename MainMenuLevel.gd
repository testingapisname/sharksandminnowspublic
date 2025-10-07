extends Node2D

signal level_changed(level_name)

func _ready():
	print("Main Menu Ready (ManeMenuLevel Scene)")

func _on_start_game_pressed() -> void:
	print("▶️ Start Game pressed")
	emit_signal("level_changed", "OneLevel")
	
func _on_high_score_pressed() -> void:
	print("📊 High Score button pressed")
	emit_signal("level_changed", "HighScoreScreenLevel")


func _on_level_select_screen_pressed() -> void:
	print("Level Select button pressed")
	emit_signal("level_changed", "levelSelectLevel")
