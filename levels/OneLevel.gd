extends Node2D
signal level_changed(level_name)

var minnow_scene := preload("res://Entities/Minnow/Minnow.tscn")
var rng := RandomNumberGenerator.new()

@onready var bg_tilemap  : TileMapLayer = $"MyMap/BackgroundTileMap"
@onready var item_tilemap: TileMapLayer = $"MyMap/ItemTileMap"

func _ready() -> void:
	print("🟢 OneLevel ready")
	print("bg:", bg_tilemap, " item:", item_tilemap)
	if bg_tilemap == null or item_tilemap == null:
		push_error("❌ TileMaps missing under MyMap in OneLevel.tscn"); return

	# Spawn using your global params (autoload named Level)
	if has_node("/root/Level"):
		load_level_parameters(Level.level_parameters)
	else:
		push_error("❌ Autoload '/root/Level' not found")

func load_level_parameters(params: Dictionary) -> void:
	print("⚙️ load_level_parameters()")
	var count := int(params.get("minnow_count", 2))
	for i in count:
		instance_minnow()

func instance_minnow() -> void:
	if minnow_scene == null:
		push_error("❌ Minnow scene missing"); return

	var m := minnow_scene.instantiate()

	# Big visible area; tweak to taste
	var spawn_area := Rect2(-500, -300, 1000, 600)
	var p := Vector2(
		spawn_area.position.x + rng.randf_range(0.0, spawn_area.size.x),
		spawn_area.position.y + rng.randf_range(0.0, spawn_area.size.y)
	)
	m.position = p

	# Ensure it renders above water while testing
	m.z_index = 100
	# m.modulate = Color(1, 0, 0) # uncomment for bright red debug

	add_child(m)
	print("🫧 Spawned minnow at:", m.global_position)
	if m.has_method("arise"):
		m.arise()
