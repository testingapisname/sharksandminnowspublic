# Pause Menu Script

This script is designed for managing a pause menu in a Godot game. It allows players to pause the game, adjust audio settings, and return to the main menu.

## Features

- **Pause Functionality**: The game can be paused and resumed.
- **Volume Control**: Players can adjust the volume for overall sound, sound effects (SFX), and music through sliders.
- **Scene Management**: Players can return to the main menu from the pause menu.

## Signals

- `level_changed(level_name)`: Emitted when the level changes. You can connect this signal to other scripts to handle level transitions.

## Variables

- `level_name`: A variable to store the name of the current level.

## Functions

### `_on_Resume_pressed()`
Resumes the game and toggles the visibility of the pause menu.

### `_input(event)`
Handles input events. If the pause action is pressed, it resumes the game and toggles the visibility of the pause menu.

### `_on_HSlider_value_changed(value)`
Sets the master audio bus volume based on the value from the volume slider.

### `_on_SFXVolumeSlider_value_changed(value)`
Sets the sound effects audio bus volume based on the value from the SFX volume slider.

### `_on_MusicVolumeSlider_value_changed(value)`
Sets the music audio bus volume based on the value from the music volume slider.

### `_on_MainMenu_pressed()`
Resumes the game and changes the scene to the main menu.

## Usage

1. Attach this script to a `ColorRect` node that serves as your pause menu overlay.
2. Ensure that your input actions include a "pause" action.
3. Connect the volume sliders to the respective functions to allow for dynamic volume adjustment.
4. Connect the button signals to the appropriate functions for resuming and returning to the main menu.

## Example Scene Setup

1. Create a `ColorRect` node for the pause menu.
2. Add `HSlider` nodes for Master, SFX, and Music volume controls.
3. Add buttons for "Resume" and "Main Menu" and connect their signals to the corresponding functions in this script.
