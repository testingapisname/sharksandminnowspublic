extends Node2D

signal level_changed(level_name)

onready var screen_fader: TextureRect = $FadeLayer/ScreenFader
#onready var minnow_scene = get_node("/root/Main/SceneSwitcher/MainMenuLevel/Minnow")#preload("res://Entities/Minnow/Minnow.tscn")
var minnow_scene = preload("res://Entities/Minnow/Minnow.tscn")


export var spawn_area_minnows : Rect2 = Rect2(0, 0, 0, 0)
var shallowReachedCount = 0
export var max_minnows = 10
export var start_minnows = 10
export var more_minnows = 0

var minnow_StartPos = -620.237579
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
	$ClickLabel.text = "Clicks: " + str(level_parameters.clicks)
	$MinnowCountLabel.text = "Minnow Count: " + str(level_parameters.minnow_count)
	tilemap = get_node("/root/Main/SceneSwitcher/MainMenuLevel/TileMap")
	tree_tilemap = get_node("/root/Main/SceneSwitcher/MainMenuLevel/TileMap")
	
	if get_node("/root/Main/SceneSwitcher/MainMenuLevel/TileMap"):
		rng.randomize()
		for i in range(start_minnows):
			instance_minnow(i)
			level_parameters.minnow_count = start_minnows
	
	rng.randomize()
	#for i in range(start_minnows):
	#	instance_minnow()
		#print("Minnow Count: " + str(minnow_count))
	#	level_parameters.minnow_count = start_minnows
		
func instance_minnow(i):
	#print(minnow_StartPos)
	# Instance the minnow scene and add it to the scene tree
	var minnow = minnow_scene.instance()
	#var minnow = minnow_scene
	#print(minnow.get_instance_id())
	# Place the skeleton in a valid position
#	var test = globalGameVariables.minnow_count
	#var valid_position = false
	#while not valid_position:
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

	if i == 0:
		#	placehold=0
		#	print("Minnow Count while minnow_count == 0: " + str(minnow_StartPos))
		print(i)
		print(minnow.position.x)
	#	print(minnow.get_class())
		print(typeof(minnow.position.x))
		minnow.position.x = 0
		print(minnow.position.x)
		minnow.position.y = -670.309875
		#	print("Minnow Position X : " + str(minnow.position.x))
		#	print("Minnow Position y : " + str(minnow.position.y))
		#	print("Minnow # " + str(minnow_count))
			#print("Minnow Position X: " + str(minnow.position.x))
			#print("Minnow Position Y: " + str(minnow.position.y))
	elif i == 0:
		#	placehold=0
			#print("Minnow position " + str(minnow.position.x))
			#minnow.position.x = -450.237579
			#print("Minnow Count while minnow_count > 0: " + str(minnow_StartPos))
		print(minnow.position.x)
		minnow.position.x = 200
		minnow.position.y = -670.309875
		print(minnow.position.x)
		#minnow.position.y = minnow.position.y + 25
			#minnow_StartPos = minnow.position.x
			#minnow.position.y = 920.309875
		#	print("Minnow Position X : "+str(minnow.position.x))
		#	print("Minnow Position y : "+str(minnow.position.y))
			#print("Minnow # " + str(minnow_count))
			#print("Minnow Position X: " + str(minnow.position.x))
			#print("Minnow Position Y: " + str(minnow.position.y))
		#valid_position = test_position(minnow.position)
		# Play skeleton's birth animation
	elif i == 1:
		print(minnow.position.x)
		minnow.position.x = 300
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 2:
		print(minnow.position.x)
		minnow.position.x = 400
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 3:
		print(minnow.position.x)
		minnow.position.x = 500
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 4:
		print(minnow.position.x)
		minnow.position.x = 700
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 5:
		print(minnow.position.x)
		minnow.position.x = 800
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 6:
		print(minnow.position.x)
		minnow.position.x = 900
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 7:
		print(minnow.position.x)
		minnow.position.x = 1000
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 8:
		print(minnow.position.x)
		minnow.position.x = 1100
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 9:
		print(minnow.position.x)
		minnow.position.x = 1200
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i == 10:
		print(minnow.position.x)
		minnow.position.x = 1300
		minnow.position.y = -670.309875
		print(minnow.position.x)
	elif i > 10:
		print(minnow.position.x)
		minnow.position.x = 300
		minnow.position.y = -670.309875
		print(minnow.position.x)
	add_child(minnow)
	minnow.arise()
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
