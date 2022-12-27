extends Node2D

signal level_changed(level_name)

#onready var screen_fader: TextureRect = $FadeLayer/ScreenFader
#onready var minnow_scene = get_node("/root/Main/SceneSwitcher/MainMenuLevel/Minnow")#preload("res://Entities/Minnow/Minnow.tscn")
var minnow_scene = preload("res://Entities/Minnow/Minnow.tscn")


export var spawn_area_minnows : Rect2 = Rect2(0, 0, 0, 0)
var shallowReachedCount = 0
export var max_minnows = 10
export var start_minnows = 10
export var more_minnows = 0
var seconds: int = 0
var minutes: int = 0
var timer

var itemListPosition : Vector2 = Vector2(600,-150)

var fastestScoresItemList : ItemList = ItemList.new()

var backgroundTileMap
var itemTileMap
var getLevelNode
var tilemaps
export var spawn_area : Rect2 = Rect2(-600, -350, 700, 1000)

var minnowArray = []

var x = -50
var y = 420

var minnow_StartPos = -620.237579
var placehold = 0
var secondsToMinutes

var tilemap
var tree_tilemap
var rng = RandomNumberGenerator.new()

export (String) var level_name = "level"

var level_parameters := {
	"clicks": 0,
	"minnow_count": 2,
	"currentLevel": 0,
	"fastestTimes": {"Level One" : [],"Level Two" : [],"Level Three" : [],"Level Four" : []},
	#"fastestTimes": ["Level One 04:04", "Level Two 05:05", "Level Three 06:06"],
	"score": 0,
	"fastestTimesPage": 1
}
#onready var CountDownLabel = get_node("/root/Main/SceneSwitcher/MainMenuLevel/CountDownLabel")

func load_level_parameters(new_level_parameters: Dictionary):
	#print("Load Level Parameters: " + str(Level.level_parameters.minnow_count))
	level_parameters = new_level_parameters
	Level.level_parameters.minnow_count = 2
	#$ClickLabel.text = "Clicks: " + str(Level.level_parameters.clicks)
	#$MinnowCountLabel.text = "Minnow Count: " + str(Level.level_parameters.minnow_count)
	print("Does this happen?")
	tilemaps = get_tilemaps()
	tilemap = tilemaps[0]#get_parent().get_node("OneLevel/BackgroundTileMap")
	#print("Background Tilemap" + str(tilemap))#get_node("/root/Main/SceneSwitcher/MainMenuLevel/TileMap")
	tree_tilemap = tilemaps[1]#get_parent().get_node("ItemTileMap")#get_node("/root/Main/SceneSwitcher/MainMenuLevel/TileMap")
	#print(level_name)
	if level_name == "MainMenuLevel":
		y = -470
	if level_name == "HighScore":
		#print("Here")
		#Level.level_parameters.fastestTimes.sort()
		for time in Level.level_parameters.fastestTimes:
			#print(time)
			$ItemList.add_item(time)
		self.add_child(fastestScoresItemList)
		fastestScoresItemList.rect_global_position.x = 743
		fastestScoresItemList.rect_global_position.y = -950
		fastestScoresItemList.rect_size.x = 391
		fastestScoresItemList.rect_size.y = 500
		print(Level.level_parameters.fastestTimes["Level One"])
		Level.level_parameters.fastestTimes["Level One"].sort()
		Level.level_parameters.fastestTimes["Level Two"].sort()
		print(Level.level_parameters.fastestTimes["Level Three"])
		Level.level_parameters.fastestTimes["Level Three"].sort()
		print(Level.level_parameters.fastestTimes["Level Three"])
		for time in Level.level_parameters.fastestTimes["Level One"]:
			#fastestScoresItemList.add_item(str(time))
			fastestScoresItemList.add_item("Level One: " + str(minutes_and_seconds(int(time))))
	#	for level in Level.level_parameters.fastestTimes:
			#print(time)
			#if level.key == "Level One":
			#	for time in Level.level_parameters.fastestTimes[level.key]:
			#		fastestScoresItemList.add_item(time)
			#		print(time)
			
		print(fastestScoresItemList)
	else:
		print(Level.level_parameters.minnow_count)
		for i in range(Level.level_parameters.minnow_count):
	#	print(i)
			if Level.level_parameters.currentLevel == 1:
				y = 200
				x = x + 50
				instance_minnow(x,y,level_parameters)
			else:
				y = 200
				x = x + 50
				instance_minnow(x,y,level_parameters)
			
func get_tilemaps():
	print("Get Tile Maps Get Level: " + get_level())
	getLevelNode = get_level()
	backgroundTileMap = get_parent().get_node(getLevelNode + "/BackgroundTileMap")
	itemTileMap = get_parent().get_node(getLevelNode + "/ItemTileMap")
	return [backgroundTileMap, itemTileMap]
	
func get_level():
	print("Current Level Parameter: " + str(Level.level_parameters.currentLevel))
	if Level.level_parameters.currentLevel == 1:
		return "OneLevel"
	if Level.level_parameters.currentLevel == 2:
		return "TwoLevel"
	if Level.level_parameters.currentLevel == 3:
		print("Is it ever 3")
		return "ThreeLevel"
	if Level.level_parameters.currentLevel == 4:
		print("Is it ever 5")
		return "FourthLevel"
	else:
		Level.level_parameters.currentLevel = 1
		return "OneLevel"
			
func _process(delta):
#	print("Process Level Name" + str(level_name))
	if Level.level_parameters.minnow_count == 0:
		#print("You Win")
		#print(str(Level.level_parameters.fastestTimes))
		#Level.level_parameters.currentLevel = Level.level_parameters.currentLevel + 1
		print("Emit Level Change on Minnow Count = 0")
		emit_signal("level_changed", level_name)
	if SharkStats.health < 1:
		emit_signal("level_changed", "level")
		

func instance_minnow(x,y, level_parameters):
	# Instance the minnow scene and add it to the scene tree
	var minnow = minnow_scene.instance()
	#print(minnow)
	# Place the minnow in a valid position
	print("Get Level before if: " + get_level())
	if get_level() == "OneLevel":
		spawn_area = Rect2(-600, -350, 700, 1000)
	if get_level() == "TwoLevel":
		print("Two Level: " + get_level())
		spawn_area = Rect2(5000, 0, 700, 1000)
	if get_level() == "ThreeLevel":
		print("Three Level: " + get_level())
		spawn_area = Rect2(0, 0, 700, 500)
	else:
		spawn_area = Rect2(0, 0, 700, 1000)
	var valid_position = false
	while not valid_position:
		minnow.position.x = spawn_area.position.x + rng.randf_range(0, spawn_area.size.x)
		minnow.position.y = spawn_area.position.y + rng.randf_range(0, spawn_area.size.y)
		print("Minnow Position X: "+str(minnow.position.x))
		print("Minnow Position Y: "+str(minnow.position.y))
		#print("Rand Range X: " + str(rng.randf_range(0, spawn_area.size.x)))
		#print("Rand Range Y: " + str(rng.randf_range(0, spawn_area.size.y)))
		#print("Spawn_area X: " + str(spawn_area.position.x))
		#print("Spawn_area y: " + str(spawn_area.position.y))
		#print("Rand_Range + Spawn_area X: " + str(spawn_area.position.x + rng.randf_range(0, spawn_area.size.x)))
		#print("Rand_Range + Spawn_area Y: " + str(spawn_area.position.y + rng.randf_range(0, spawn_area.size.y)))
		#minnow.position.x = spawn_area.position.x + rng.randf_range(0, spawn_area.size.x)
		#minnow.position.y = spawn_area.position.y + rng.randf_range(0, spawn_area.size.y)
		#print("Minnow Position X: " + str(minnow.position.x))
		#print("Minnow Position Y: " + str(minnow.position.y))
		#print("Minnow Position: " + str(minnow.position))
		valid_position = test_position(minnow.position)
	#minnow.position.x = x
	#minnow.position.y = y
	
	
	add_child(minnow)
	minnow.arise()
	#minnowArray.append(minnow.get_path_to())
		
func test_position(position : Vector2):
	# Check if the cell type in this position is grass or sand
	#print("Is this dying here")
	print(tilemap)	
	var cell_coord = tilemap.world_to_map(position)
	#print(cell_coord)
	var cell_type_id = tilemap.get_cellv(cell_coord)
	var grass_or_sand = (cell_type_id == tilemap.tile_set.find_tile_by_name("grass")) || (cell_type_id == tilemap.tile_set.find_tile_by_name("sand"))
	#print("This is grass_or_sand: " + str(grass_or_sand))
	# Check if there's a tree in this position
	cell_coord = tree_tilemap.world_to_map(position)
	cell_type_id = tree_tilemap.get_cellv(cell_coord)
	var no_trees = (cell_type_id != tilemap.tile_set.find_tile_by_name("tree"))
	
	cell_coord = tilemap.world_to_map(position)
	cell_type_id = tilemap.get_cellv(cell_coord)
	var no_water = (cell_type_id == tilemap.tile_set.find_tile_by_name("01Darkwater"))
	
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
	if no_water == true:
		print(no_water)
		return no_water
	else:
	#	print(no_water)
		return false

func play_loaded_sound() -> void:
#	print("Plays sound")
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
	#print(print_tree_pretty())
	#print("Pressed Change Scene")
	$ButtonClickedSound.play()
	$ChangeSceneButton.disabled = true
	#print(level_name)
	Level.level_parameters.currentLevel = Level.level_parameters.currentLevel + 1
	emit_signal("level_changed", level_name)

func _on_ClickButton_pressed() -> void:
	#print("Pressed Click Button")
	set_clicks(level_parameters.clicks + 1)


func _on_HighScoreButton_pressed():
#	print("Pressed High Score Button Scene")
	$ButtonClickedSound.play()
	$ChangeSceneButton.disabled = true
	Level.level_parameters.score = 1
	Level.level_parameters.fastestTimesPage = 1
	#for minnow in minnowArray:
	#	get_node(minnow).queue_free()
	emit_signal("level_changed", "HighScoreScreen")


func _on_MainMenu_pressed():
	get_tree().change_scene("res://Main.tscn")
	
func _on_NextLevel_pressed():
	Level.level_parameters.fastestTimesPage += 1
	if Level.level_parameters.fastestTimesPage == 4:
		Level.level_parameters.fastestTimesPage = 3
	fastestScoresItemList.clear()
	if Level.level_parameters.fastestTimesPage == 1:
		for time in Level.level_parameters.fastestTimes["Level One"]:
			#fastestScoresItemList.add_item(str(time))
			Level.level_parameters.fastestTimes["Level One"].sort()
			fastestScoresItemList.add_item("Level One: " + str(minutes_and_seconds(int(time))))
	if Level.level_parameters.fastestTimesPage == 2:
		for time in Level.level_parameters.fastestTimes["Level Two"]:
			#fastestScoresItemList.add_item(str(time))
			fastestScoresItemList.add_item("Level Two: " + str(minutes_and_seconds(int(time))))
	if Level.level_parameters.fastestTimesPage == 3:
		for time in Level.level_parameters.fastestTimes["Level Three"]:
			#fastestScoresItemList.add_item(str(time))
			fastestScoresItemList.add_item("Level Three: " + str(minutes_and_seconds(int(time))))
				
func _on_PreviousLevel_pressed():
	Level.level_parameters.fastestTimesPage -= 1
	fastestScoresItemList.clear()
	if Level.level_parameters.fastestTimesPage == 0:
		Level.level_parameters.fastestTimesPage = 1
	if Level.level_parameters.fastestTimesPage == 1:
		for time in Level.level_parameters.fastestTimes["Level One"]:
			#fastestScoresItemList.add_item(str(time))
			Level.level_parameters.fastestTimes["Level One"].sort()
			fastestScoresItemList.add_item("Level One: " + str(minutes_and_seconds(int(time))))
	if Level.level_parameters.fastestTimesPage == 2:
		for time in Level.level_parameters.fastestTimes["Level Two"]:
			#fastestScoresItemList.add_item(str(time))
			Level.level_parameters.fastestTimes["Level Two"].sort()
			fastestScoresItemList.add_item("Level Two: " + str(minutes_and_seconds(int(time))))
	if Level.level_parameters.fastestTimesPage == 3:
		for time in Level.level_parameters.fastestTimes["Level Three"]:
			#fastestScoresItemList.add_item(str(time))
			Level.level_parameters.fastestTimes["Level Three"].sort()
			fastestScoresItemList.add_item("Level Three: " + str(minutes_and_seconds(int(time))))
var time
var remaining_seconds
func minutes_and_seconds(seconds: int):
	# Calculate the number of minutes
	minutes = floor(seconds / 60)

	# Calculate the remaining seconds
	remaining_seconds = seconds % 60


	if minutes < 10 and remaining_seconds < 10:
		time = "0" + str(minutes) + ":0" + str(remaining_seconds)
	elif remaining_seconds < 10:
		time = str(minutes) + ":0" + str(remaining_seconds)
	elif minutes < 10:
		time = "0" + str(minutes) + ":" + str(remaining_seconds)
	else:
		time = str(minutes) + ":" + str(remaining_seconds)

	# Return the minutes and seconds as a string
	return time

	#print(get_tree(
	# Use the built-in sort function to sort the array using the compare function

# Example usageOutputs ["00:45", "01:15", "01:30", "02:15"]


# output: ['00:45', '01:30', '1:00', '2:15']
