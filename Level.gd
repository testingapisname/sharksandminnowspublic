extends Node2D

signal level_changed(level_name)

onready var screen_fader: TextureRect = $FadeLayer/ScreenFader
#var minnow_scene = preload("res://Entities/Minnow/Minnow.tscn")


export var spawn_area_minnows : Rect2 = Rect2(0, 0, 0, 0)
var shallowReachedCount = 0
export var max_minnows = 10
export var start_minnows = 10
export var more_minnows = 0

var minnow_StartPos = -420.237579
var placehold = 0

var tilemap
var tree_tilemap
var rng = RandomNumberGenerator.new()

export (String) var level_name = "level"

var level_parameters := {
	"clicks": 0,
	"minnow_count": 10
}

func load_level_parameters(new_level_parameters: Dictionary):
	level_parameters = new_level_parameters
	print($ClickLabel)
	$ClickLabel.text = "Clicks: " + str(level_parameters.clicks)
	print($MinnowCountLabel)
	$MinnowCountLabel.text = "Minnow Count: " + str(level_parameters.minnow_count)
	print("Level")
	print(get_tree().root.get_child(0))
	tilemap = get_tree().root.get_node("./TileMap")
	tree_tilemap = get_tree().root.get_node("./TileMap")
	
	rng.randomize()
	for i in range(start_minnows):
		instance_minnow()
		#print("Minnow Count: " + str(minnow_count))
		level_parameters.minnow_count = start_minnows
		
func instance_minnow():
	# Instance the minnow scene and add it to the scene tree
	#var minnow = minnow_scene.instance()
	#add_child(minnow)
	#print(minnow.get_instance_id())
	# Place the skeleton in a valid position
#	var test = globalGameVariables.minnow_count
	var valid_position = false
	while not valid_position:
		#minnow.position.x = spawn_area.position.x + rng.randf_range(0, spawn_area.size.x)
		#minnow.position.y = spawn_area.position.y + rng.randf_range(0, spawn_area.size.y)
		#print("Rand Range X: " + str(rng.randf_range(0, spawn_area.size.x)))
		#print("Rand Range Y: " + str(rng.randf_range(0, spawn_area.size.y)))
		#print("Spawn_area X: " + str(spawn_area.position.x))
		#print("Spawn_area y: " + str(spawn_area.position.y))
		#print("Rand_Range + Spawn_area X: " + str(spawn_area.position.x + rng.randf_range(0, spawn_area.size.x)))
		#print("Rand_Range + Spawn_area Y: " + str(spawn_area.position.y + rng.randf_range(0, spawn_area.size.y)))
	#	minnow.position.x = spawn_area.position.x + rng.randf_range(0, spawn_area.size.x)
		#minnow.position.y = spawn_area.position.y + rng.randf_range(0, spawn_area.size.y)
		#print("Minnow Position X: " + str(minnow.position.x))
		#print("Minnow Position Y: " + str(minnow.position.y))
		#print("Minnow Position: " + str(minnow.position))

		if level_parameters.minnow_count == 0:
			placehold=0
		#	print("Minnow Count while minnow_count == 0: " + str(minnow_StartPos))
	#		minnow.position.x = minnow_StartPos
		#	minnow.position.y = 970.309875
		#	print("Minnow Position X : " + str(minnow.position.x))
		#	print("Minnow Position y : " + str(minnow.position.y))
		#	print("Minnow # " + str(minnow_count))
			#print("Minnow Position X: " + str(minnow.position.x))
			#print("Minnow Position Y: " + str(minnow.position.y))
		elif level_parameters.minnow_count > 0:
			placehold=0
			#print("Minnow position " + str(minnow.position.x))
			#minnow.position.x = -450.237579
			#print("Minnow Count while minnow_count > 0: " + str(minnow_StartPos))
			#minnow.position.x = minnow_StartPos + 100
			#minnow_StartPos = minnow.position.x
			#minnow.position.y = 920.309875
		#	print("Minnow Position X : "+str(minnow.position.x))
		#	print("Minnow Position y : "+str(minnow.position.y))
			#print("Minnow # " + str(minnow_count))
			#print("Minnow Position X: " + str(minnow.position.x))
			#print("Minnow Position Y: " + str(minnow.position.y))
			#minnow.position.x = -420.697579
			#minnow.position.y = -675.309875
		#valid_position = test_position(minnow.position)
		# Play skeleton's birth animation
	#minnow.arise()
	# Connect Skeleton's death signal to the spawner
	#print(minnow_count)
	#minnow.connect("death", self, "_on_Skeleton_death")
		
func test_position(position : Vector2):
	# Check if the cell type in this position is grass or sand
	#print(tilemap)
	
	var cell_coord = tilemap.world_to_map(position)
	var cell_type_id = tilemap.get_cellv(cell_coord)
	var grass_or_sand = (cell_type_id == tilemap.tile_set.find_tile_by_name("grass")) || (cell_type_id == tilemap.tile_set.find_tile_by_name("sand"))
	#print("This is grass_or_sand: " + str(grass_or_sand))
	# Check if there's a tree in this position
	cell_coord = tree_tilemap.world_to_map(position)
	cell_type_id = tree_tilemap.get_cellv(cell_coord)
	var no_trees = (cell_type_id != tilemap.tile_set.find_tile_by_name("tree"))
	
	cell_coord = tree_tilemap.world_to_map(position)
	cell_type_id = tree_tilemap.get_cellv(cell_coord)
	var no_water = (cell_type_id != tilemap.tile_set.find_tile_by_name("water"))
	
	if grass_or_sand != true and no_trees != true:
	#	print("both are false")
		placehold=0
	elif grass_or_sand == true and no_trees == true:
		#print("both are true")
		placehold=0
	elif grass_or_sand != true and no_trees == true:
		placehold=0
	#	print("no_trees is true, grass_or_sand is false")
	elif grass_or_sand == true and no_trees != true and no_water != false:
		placehold=0
	#	return true
	# If the two conditions are true, the position is valid
#	print("This is no_water: " + str(no_water))
	no_water = true
	return no_water

func play_loaded_sound() -> void:
	print("Plays sound")
	$LevelLoadedSound.play()
	$ChangeSceneButton.disabled = false

func cleanup():
	if $ButtonClickedSound.playing:
		yield($ButtonClickedSound, "finished")
	queue_free()

func set_clicks(new_click_amount: int):
	level_parameters.clicks = new_click_amount
	$ClickLabel.text = "Clicks: " + str(level_parameters.clicks)

func _on_ChangeSceneButton_pressed() -> void:
	print("Pressed Change Scene")
	$ButtonClickedSound.play()
	$ChangeSceneButton.disabled = true
	print(level_name)
	emit_signal("level_changed", level_name)

func _on_ClickButton_pressed() -> void:
	print("Pressed Click Button")
	set_clicks(level_parameters.clicks + 1)
