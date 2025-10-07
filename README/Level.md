# Level Management Script

## Overview
git push public public-temp:master
This script is responsible for managing the game levels in a 2D environment using the Godot Engine. It handles the spawning of entities, level parameters, tile maps, and UI interactions related to level transitions.

## Signals

- `level_changed(level_name)`: Emitted when the level changes, with the name of the new level as an argument.

## Variables

- `minnow_scene`: Preloaded scene for the minnow entity.
- `spawn_area_minnows`: Defines the spawn area for minnows.
- `max_minnows`: Maximum number of minnows allowed in the level.
- `start_minnows`: Initial number of minnows to spawn.
- `more_minnows`: Additional minnows to spawn.
- `seconds` and `minutes`: Timer variables for level duration.
- `itemListPosition`: Position for displaying the fastest scores item list.
- `fastestScoresItemList`: Instance of `ItemList` to show fastest scores.
- `backgroundTileMap` and `itemTileMap`: References to the respective tile maps in the level.
- `level_name`: Name of the current level.
- `level_parameters`: Dictionary holding various parameters related to the current level.

## Functions

### `_ready()`

Called when the node enters the scene tree. Initializes tile maps and checks conditions to determine if loading is required.

### `get_tilemaps()`

Returns an array of the background and item tile maps for the current level.

### `load_level_parameters(new_level_parameters: Dictionary)`

Loads new level parameters and initializes the fastest scores list if on the High Score screen.

### `get_level()`

Determines and returns the name of the current level based on the level index.

### `_process(delta)`

Checks for conditions to change the level based on minnow count and player health.

### `instance_minnow(x, y, level_parameters)`

Instances a minnow at a valid position within the defined spawn area.

### `test_position(position: Vector2) -> bool`

Validates if a given position is suitable for spawning by checking against tile maps.

### `play_loaded_sound()`

Plays a sound indicating the level has loaded.

### `cleanup()`

Handles cleanup of sounds and resources when transitioning between scenes.

### `set_clicks(new_click_amount: int)`

Updates the click count in level parameters.

### Button Handlers

- `_on_ChangeSceneButton_pressed()`: Advances to the next level.
- `_on_ClickButton_pressed()`: Increments the click count.
- `_on_HighScoreButton_pressed()`: Shows the high score screen.
- `_on_MainMenu_pressed()`: Changes to the main menu scene.
- `_on_NextLevel_pressed()`: Navigates to the next fastest scores page.
- `_on_PreviousLevel_pressed()`: Navigates to the previous fastest scores page.

### `update_fastest_scores()`

Updates the fastest scores item list based on the current page.

### `minutes_and_seconds(seconds: int) -> String`

Converts seconds into a formatted string of minutes and seconds.

## Usage

1. Attach this script to a `Node2D` in your scene that represents the level.
2. Ensure the `minnow_scene` path is correct and the necessary scenes are preloaded.
3. Adjust `spawn_area`, `max_minnows`, and other parameters as needed to fit your game design.
4. Implement the necessary UI elements and connect signals to the appropriate button handlers.

## Notes

- This script assumes the existence of the necessary tile maps and UI components within the scene hierarchy.
- Adjust tile IDs and other constants as per your game's requirements.
