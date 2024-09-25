# Shark Game Level Manager

## Overview

This is a level manager script for a 2D game developed using the Godot Engine. It handles level transitions and manages the game's state, including health and scores, while providing a smooth fade-in and fade-out effect during scene changes.

## Features

- Seamless level transitions with fade effects.
- Handles game state changes, including player health and scoring.
- Supports various levels, such as grass, desert, and main menu.

## Constants

- `FADE_IN_TIME`: Time taken for the fade-in effect (0.5 seconds).
- `FADE_OUT_TIME`: Time taken for the fade-out effect (5.5 seconds).

## Variables

- `next_level`: Holds the next level to be loaded.
- `screen_fader`: Reference to the `TextureRect` node used for fading.
- `current_level`: Reference to the currently active level.
- `anim`: Reference to the `AnimationPlayer` node.
- `myString`: A string variable for demonstration purposes.

## Functions

### `_ready()`

Called when the node is added to the scene. It initializes the level manager by:
- Printing a debug string.
- Fading out the screen.
- Fading in the screen.
- Connecting the `level_changed` signal from the current level to handle level changes.

### `handle_level_changed(current_level_name: String)`

Handles the logic for changing levels based on the current level's name. It updates the `next_level` based on predefined level names and adjusts the game state (e.g., health and score) accordingly.

### `transfer_data_between_scenes(old_scene, new_scene)`

Transfers level parameters from the old scene to the new scene. This ensures that data such as scores and player states are maintained across different levels.

## Usage

1. Attach this script to a Node in your scene that will manage level transitions.
2. Ensure that each level has a corresponding `.tscn` file named according to the logic in `handle_level_changed`.
3. Customize the level names and game parameters as needed.

## Example Level Names

- `mainmenu`
- `grass`
- `desert`
- `One`
- `Two`
- `Three`
- `Fourth`
- `HighScoreScreen`

## Notes

- Ensure that the scene files exist at the specified paths in the script.
- Adjust the `SharkStats.health` variable and scoring logic according to your game mechanics.
- Use the `AnimationPlayer` node for managing animations during transitions.
