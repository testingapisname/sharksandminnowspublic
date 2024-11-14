extends Node2D

signal level_changed(level_name)

var minnow_scene = preload("res://Entities/Minnow/Minnow.tscn")

@export var spawn_area_minnows : Rect2 = Rect2(0, 0, 0, 0)
var shallowReachedCount = 0
@export var max_minnows = 10
@export var start_minnows = 10
@export var more_minnows = 0
var seconds: int = 0
var minutes: int = 0
var timer

var itemListPosition : Vector2 = Vector2(600,-150)

var fastestScoresItemList : ItemList = ItemList.new()

var backgroundTileMap : TileMapLayer
var itemTileMap : TileMapLayer
var getLevelNode
var tilemaps : Array
@export var spawn_area : Rect2 = Rect2(-600, -350, 700, 1000)

var minnowArray = []

var x = -50
var y = 420

var minnow_StartPos = -620.237579
var placehold = 0
var secondsToMinutes

var tilemap : TileMapLayer
var tree_tilemap : TileMapLayer
var rng = RandomNumberGenerator.new()

@export var level_name: String = "level"

var level_parameters := {
	"clicks": 0,
	"minnow_count": 2,
	"currentLevel": 0,
	"fastestTimes": {"Level One": [], "Level Two": [], "Level Three": [], "Level Four": []},
	"score": 0,
	"fastestTimesPage": 1
}

func _ready() -> void:
	print("Level Script: _ready() function start")
	var parent_node = get_parent()
	#print("Get Parent Name: " + parent_node.name)
	print_tree_pretty()

	# Check the name of the parent node or some condition to determine if the level is the one you want
	print("The current level is : " + str(Level.level_parameters.currentLevel))
	if Level.level_parameters.currentLevel > 0:
		# Access TileMaps if the condition is met
		var background_tile_map = get_node("MyMap/BackgroundTileMap") as TileMapLayer
		var item_tile_map = get_node("MyMap/ItemTileMap") as TileMapLayer
		
		print("Current Node: ", self.name)
		level_name = self.name
		print("Background TileMap: ", background_tile_map)  # Use the variable directly
		print("Item Tile Map: ", item_tile_map)  # Use the variable directly
		
		if background_tile_map == null:
			print("Error: Background TileMap is not initialized.")
		if item_tile_map == null:
			print("Error: Item TileMap is not initialized.")
	else:
		print("This level does not require loading TileMapLayers.")

func get_tilemaps() -> Array:
	print("Level Script: get_tilemaps() function start")
	
	# Print the current scene name for debugging
	var current_scene_name = get_tree().get_current_scene().name
	print("Current Scene Name: ", current_scene_name)
	
	# Check if the current scene is the fastest times scene
	if current_scene_name == "HighScoreScreenLevel":  # Replace with your actual scene name
		print("Skipping tilemap loading for Fastest Times scene.")
		return []
	# Get the current level node
	var level_node = get_parent().get_node(get_level())
	
	# Access the tile maps explicitly
	var background_tile_map = level_node.get_node("MyMap/BackgroundTileMap") as TileMapLayer
	var item_tile_map = level_node.get_node("MyMap/ItemTileMap") as TileMapLayer

	print("Using Level Node - Background TileMap:", background_tile_map)
	print("Using Level Node - Item TileMap:", item_tile_map)
	return [background_tile_map, item_tile_map]



func load_level_parameters(new_level_parameters: Dictionary):
	print("Level Script: load_level_parameters() function start")
	level_parameters = new_level_parameters
	Level.level_parameters.minnow_count = 2
	print("Does this happen?" + level_name)

	if level_name == "MainMenuLevel":
		y = -470
	if level_name == "HighScore":
		for time in Level.level_parameters.fastestTimes:
			$ItemList.add_item(str(time))
		self.add_child(fastestScoresItemList)
		fastestScoresItemList.global_position.x = 743
		fastestScoresItemList.global_position.y = -950
		fastestScoresItemList.size.x = 391
		fastestScoresItemList.size.y = 500
		Level.level_parameters.fastestTimes["Level One"].sort()
		Level.level_parameters.fastestTimes["Level Two"].sort()
		Level.level_parameters.fastestTimes["Level Three"].sort()
		for time in Level.level_parameters.fastestTimes["Level One"]:
			fastestScoresItemList.add_item("Level One: " + str(minutes_and_seconds(int(time))))
		return
	if level_name == "OneLevel":
		print("In testlevel if levelname")
		print(level_name)
		tilemaps = get_tilemaps()
		tilemap = tilemaps[0]
		tree_tilemap = tilemaps[1]
		for i in range(Level.level_parameters.minnow_count):
			y = -200
			x += -50
			instance_minnow(x, y, level_parameters)
	if level_name == "level":
		print("Level Select")
	else:
		print(level_name)
		tilemaps = get_tilemaps()
		tilemap = tilemaps[0]
		tree_tilemap = tilemaps[1]
		for i in range(Level.level_parameters.minnow_count):
			y = 200
			x += 50
			instance_minnow(x, y, level_parameters)
			

func get_level() -> String:
	print("Level Script: get_level() function start")
	print(Level.level_parameters.currentLevel)
	if Level.level_parameters.currentLevel == 1:
		return "OneLevel"
	if Level.level_parameters.currentLevel == 2:
		return "TwoLevel"
	if Level.level_parameters.currentLevel == 3:
		return "ThreeLevel"
	if Level.level_parameters.currentLevel == 4:
		return "FourthLevel"
	else:
		Level.level_parameters.currentLevel = 1
		return "TestLevel"

func _process(delta):
	if Level.level_parameters.minnow_count == 0:
		print("Emit Level Change on Minnow Count = 0")
		emit_signal("level_changed", level_name)
	if SharkStats.health < 1:
		emit_signal("level_changed", "level")

func instance_minnow(x, y, level_parameters):
	print("Level Script: instance_minnow() function start")
	var minnow = minnow_scene.instantiate()
	
	if get_level() == "OneLevel":
		print("get_level() returned OneLevel")
		spawn_area = Rect2(0, 0, 155, 85)
	elif get_level() == "TwoLevel":
		spawn_area = Rect2(0, 0, 155, 85)
	elif get_level() == "ThreeLevel":
		spawn_area = Rect2(0, 0, 155, 85)
	else:
		spawn_area = Rect2(0, 0, 155, 85)

	var valid_position = false
	var attempt_count = 0
	var max_attempts = 100  # Set a limit to avoid infinite looping

	while not valid_position and attempt_count < max_attempts:
		minnow.position.x = spawn_area.position.x + rng.randf_range(0, spawn_area.size.x)
		minnow.position.y = spawn_area.position.y + rng.randf_range(0, spawn_area.size.y)
		
		# Add a check for the position (assuming test_position() returns true if valid)
		valid_position = test_position(minnow.position)
		attempt_count += 1
		
		if attempt_count >= max_attempts:
			print("Warning: Max attempts to find a valid spawn position reached.")
			valid_position = true  # Exit the loop if the max attempts are reached

	add_child(minnow)
	minnow.arise()


func test_position(position: Vector2) -> bool:
	print("Level Script: test_position() function start")

	# --- Main TileMap (Background or Ground) ---
	var tilemap_rect = tilemap.get_used_rect()
	#print("Tilemap Bounds: ", tilemap_rect)

	var cell_coord = tilemap.local_to_map(position)
	#print("Cell Coord:", cell_coord)

	# Check if coordinates are within the tilemap bounds
	if not tilemap.get_used_rect().has_point(cell_coord):
		#print("Error: Cell coordinates are out of bounds for main tilemap:", cell_coord)
		return false

	# Get the cell ID (type of tile) at the given coordinates in the main tilemap
	var cell_type_id = tilemap.get_cell_source_id(cell_coord)
	#print("Main TileMap Cell Type ID:", cell_type_id)
	
	# Check for invalid tile (-1 indicates no tile at that position)
	if cell_type_id == -1:
		#print("No valid tile at position in main tilemap:", cell_coord)
		return false

	# Assuming grass and sand have specific tile IDs (adjust these IDs as per your tile setup)
	var grass_id = 1  # Replace with actual grass tile ID
	var sand_id = 3   # Replace with actual sand tile ID
	var grass_or_sand = (cell_type_id == grass_id or cell_type_id == sand_id)
	#print("Grass or Sand:", grass_or_sand)

	# --- Water TileMap (Same as Main TileMap but checking for water) ---
	var water_cell_coord = tilemap.local_to_map(position)
	#print("Water Cell Coord:", water_cell_coord)

	# Check if coordinates are within the water tilemap bounds
	if not tilemap.get_used_rect().has_point(water_cell_coord):
		#print("Error: Cell coordinates are out of bounds for water tilemap:", water_cell_coord)
		return false

	# Get the cell ID for the water tilemap
	var water_type_id = tilemap.get_cell_source_id(cell_coord)
	#print("Water TileMap Cell Type ID:", water_type_id)
	
	# Assuming water tiles have a specific ID (adjust accordingly)
	var water_tile_id = 2  # Replace with actual water tile ID
	var no_water = (water_type_id == -1 or water_type_id != water_tile_id)
	#print("No Water:", no_water)


	# Return true if the tile is grass or sand, and there are no trees or water
	return grass_or_sand and no_water



func play_loaded_sound() -> void:
	print("Level Script: play_loaded_sound() function start")
	$LevelLoadedSound.play()
	$ChangeSceneButton.disabled = false

func cleanup():
	print("Level Script: cleanup() function start")
	if $ButtonClickedSound.playing:
		await $ButtonClickedSound.finished
	queue_free()

func set_clicks(new_click_amount: int):
	print("Level Script: set_clicks() function start")
	level_parameters.clicks = new_click_amount


func _on_ChangeSceneButton_pressed() -> void:
	print("Level Script: _on_ChangeSceneButton_pressed() function start")
	$ButtonClickedSound.play()
	$ChangeSceneButton.disabled = true
	Level.level_parameters.currentLevel += 1
	emit_signal("level_changed", level_name)

func _on_ClickButton_pressed() -> void:
	print("Level Script: _on_ClickButton_pressed() function start")
	set_clicks(level_parameters.clicks + 1)

func _on_HighScoreButton_pressed():
	print("Level Script: _on_HighScoreButton_pressed() function start")
	$ButtonClickedSound.play()
	$ChangeSceneButton.disabled = true
	Level.level_parameters.score = 1
	Level.level_parameters.fastestTimesPage = 1
	emit_signal("level_changed", "HighScoreScreen")

func _on_MainMenu_pressed():
	print("Level Script: _on_MainMenu_pressed() function start")
	get_tree().change_scene_to_file("res://Main.tscn")

func _on_NextLevel_pressed():
	print("Level Script: _on_NextLevel_pressed() function start")
	Level.level_parameters.fastestTimesPage += 1
	if Level.level_parameters.fastestTimesPage == 4:
		Level.level_parameters.fastestTimesPage = 3
	fastestScoresItemList.clear()
	update_fastest_scores()

func _on_PreviousLevel_pressed():
	print("Level Script: _on_PreviousLevel_pressed() function start")
	Level.level_parameters.fastestTimesPage -= 1
	fastestScoresItemList.clear()
	if Level.level_parameters.fastestTimesPage < 1:
		Level.level_parameters.fastestTimesPage = 1
	update_fastest_scores()

func update_fastest_scores():
	print("Level Script: update_fastest_scores() function start")
	match Level.level_parameters.fastestTimesPage:
		1:
			for time in Level.level_parameters.fastestTimes["Level One"]:
				fastestScoresItemList.add_item("Level One: " + str(minutes_and_seconds(int(time))))
		2:
			for time in Level.level_parameters.fastestTimes["Level Two"]:
				fastestScoresItemList.add_item("Level Two: " + str(minutes_and_seconds(int(time))))
		3:
			for time in Level.level_parameters.fastestTimes["Level Three"]:
				fastestScoresItemList.add_item("Level Three: " + str(minutes_and_seconds(int(time))))

var time
var remaining_seconds
func minutes_and_seconds(seconds: int) -> String:
	print("Level Script: minutes_and_seconds() function start")
	var minutes = floor(seconds / 60)
	var remaining_seconds = seconds % 60

	if minutes < 10 and remaining_seconds < 10:
		time = "0" + str(minutes) + ":0" + str(remaining_seconds)
	elif remaining_seconds < 10:
		time = str(minutes) + ":0" + str(remaining_seconds)
	elif minutes < 10:
		time = "0" + str(minutes) + ":" + str(remaining_seconds)
	else:
		time = str(minutes) + ":" + str(remaining_seconds)

	return time

func _on_level_select_screen_pressed() -> void:
	print("Level Script: _on_level_select_screen_pressed() function start")
	$ButtonClickedSound.play()
	$ChangeSceneButton.disabled = true
	Level.level_parameters.currentLevel = -1000
	emit_signal("level_changed", "levelSelect")

func _on_level_one_pressed() -> void:
	print("Level Script: _on_level_one_screen_pressed() function start")
	$ButtonClickedSound.play()
	Level.level_parameters.currentLevel = 1
	emit_signal("level_changed", "One")

func _on_level_one_2_pressed() -> void:
	print("Level Script: _on_level_one_2_screen_pressed() function start")
	$ButtonClickedSound.play()
	Level.level_parameters.currentLevel = 2
	emit_signal("level_changed", "Two")


func _on_level_one_3_pressed() -> void:
	print("Level Script: _on_level_one_3_screen_pressed() function start")
	$ButtonClickedSound.play()
	Level.level_parameters.currentLevel = 3
	emit_signal("level_changed", "Three")

func _on_level_one_4_pressed() -> void:
	print("Level Script: _on_level_one_4_screen_pressed() function start")
	$ButtonClickedSound.play()
	Level.level_parameters.currentLevel = 4
	emit_signal("level_changed", "Four")


func _on_level_one_5_pressed() -> void:
	print("Level Script: _on_level_one_5_screen_pressed() function start")
	$ButtonClickedSound.play()
	Level.level_parameters.currentLevel = 5
	emit_signal("level_changed", "Five")
