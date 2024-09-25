# Shark Game Health Display

## Overview

This script manages the health display for the player character in a 2D game developed with the Godot Engine. It tracks the player's health (represented as hearts) and updates the display accordingly.

## Variables

- `hearts`: The current number of hearts representing the player's health. It can be set using the `set_hearts` method.
- `max_hearts`: The maximum number of hearts allowed, initialized to 3. It can be set using the `set_max_hearts` method.
- `label`: A reference to the Label node used to display the player's health.

## Functions

### `set_hearts(value)`

Sets the number of hearts to a given value, ensuring it does not exceed the `max_hearts` limit. The value is clamped between 0 and `max_hearts`.

### `_ready()`

Called when the node enters the scene tree for the first time. It initializes `max_hearts` to the player's current health from `SharkStats` and updates the label to display the initial health.

### `_process(delta)`

Called every frame. It continuously updates the label to reflect the current health from `SharkStats`.

### `set_max_hearts(value)`

Sets the maximum number of hearts allowed. The value is set to be at least 3.

## Usage

1. Attach this script to a `Control` node in your scene that will manage the health display.
2. Ensure that `SharkStats.health` is properly updated elsewhere in your game logic.
3. Customize the label and styling as needed in your Godot project.

## Notes

- This script assumes the existence of a `Label` node as a child of the `Control` node.
- The hearts system can be expanded or modified to fit different health mechanics as required by your game design.
