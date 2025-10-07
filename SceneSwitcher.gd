# SceneSwitcher.gd
extends Node

@onready var screen_fader: TextureRect = $FadeLayer/ScreenFader
@onready var anim: AnimationPlayer = $AnimationPlayer

var current_level: Node = null
var cache: Dictionary = {}  # path -> PackedScene

# Map friendly names to scene paths. Anything not here falls back to "res://<Name>.tscn".
const SCENE_MAP := {
	"MainMenuLevel":        "res://MainMenuLevel.tscn",
	"LevelSelectLevel":     "res://levelSelectLevel.tscn", # <-- fix this line
	"HighScoreScreenLevel": "res://HighScoreScreenLevel.tscn",
	# If a level file lives in a folder or has a different filename, add it explicitly:
	"OneLevel":             "res://OneLevel.tscn",         # (you already have this file)
}

func _ready() -> void:
	print("🟢 SceneSwitcher _ready")
	await fade_out()
	_switch_to_name("MainMenuLevel")  # initial scene (no await needed)
	fade_in()                         # start fade-in without awaiting

func on_level_changed(next_level_name: String) -> void:
	print("➡️ Switching to:", next_level_name)
	await fade_out()
	_switch_to_name(next_level_name)
	await fade_in()

func _switch_to_name(name: String) -> void:
	# Disconnect and remove current scene
	if current_level != null:
		if current_level.has_signal("level_changed"):
			if current_level.is_connected("level_changed", Callable(self, "on_level_changed")):
				current_level.disconnect("level_changed", Callable(self, "on_level_changed"))
		current_level.queue_free()
		current_level = null

	var scene_path := _resolve_scene_path(name)
	var packed := _get_or_load(scene_path)
	if packed == null:
		push_error("SceneSwitcher: failed to load scene at %s" % scene_path)
		return

	var next_scene := packed.instantiate()
	add_child(next_scene)
	current_level = next_scene

	# Auto-wire level_changed if present
	if current_level.has_signal("level_changed"):
		current_level.connect("level_changed", Callable(self, "on_level_changed"))

func _resolve_scene_path(name: String) -> String:
	if SCENE_MAP.has(name):
		return String(SCENE_MAP[name])
	# Fallback guess
	return "res://%s.tscn" % name

func _get_or_load(path: String) -> PackedScene:
	if cache.has(path):
		return cache[path]
	var res := load(path)
	if res is PackedScene:
		cache[path] = res
		return res
	return null

func fade_out() -> void:
	if screen_fader.has_method("fade_out"):
		screen_fader.fade_out()
	anim.play("fade_out")
	await anim.animation_finished

func fade_in() -> void:
	if screen_fader.has_method("fade_in"):
		screen_fader.fade_in()
	anim.play("fade_in")
	await anim.animation_finished
