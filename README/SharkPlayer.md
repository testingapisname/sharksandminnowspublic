# Shark Player Script

This script is designed for a player character in a 2D game built with Godot Engine. It controls player movement, manages attack actions, and keeps track of time and stats.

## Features

- **Movement**: The player can move in all four directions with adjustable speed, friction, and acceleration.
- **Attack**: Implements an attack mechanism with cooldown and damage functionality.
- **Timer**: Tracks the elapsed time and displays it on the screen.
- **Animation**: Handles character animations based on movement and attack direction.
- **Signals**: Emits signals to notify changes in player stats.

## Variables

### Player Stats
- `@export var speed`: Movement speed of the player (default: 500).
- `@export var friction`: Friction applied to the player's movement (default: 0.005).
- `@export var acceleration`: Acceleration applied when moving (default: 0.1).
- `var seconds`: Seconds for the timer.
- `var minutes`: Minutes for the timer.

### Attack Variables
- `@export var attack_cooldown_time`: Time in milliseconds between attacks (default: 1000).
- `var next_attack_time`: Time until the next attack can be executed.
- `var attack_damage`: Damage dealt by the player's attack (default: 90).

### Miscellaneous
- `var boostTimer`: Timer variable for boost mechanics.
- `var last_direction`: Last movement direction of the player.
- `var attack_playing`: Indicates if an attack animation is currently playing.

## Signals

- `player_stats_changed`: Emitted when player stats change.
- `get_player`: Emitted to retrieve the player node.

## Functions

### `_ready()`
Initializes the player node and starts the timer. Displays the current minnow count.

### `_process(delta)`
Updates the UI with the current minnow count and checks for level completion.

### `_on_timer_Timeout()`
Updates the timer every second, incrementing seconds and minutes accordingly.

### `_physics_process(delta)`
Handles player input, movement, and animations.

### `animates_player(direction: Vector2)`
Plays the appropriate animation based on the player's movement direction.

### `get_animation_direction(direction: Vector2)`
Returns the animation direction based on the player's movement vector.

### `_input(event)`
Handles input events for attacking and pausing the game.

### `hit(damage)`
Handles damage taken by the player.

### `_on_AnimatedSprite_animation_finished()`
Resets the attack state when the animation finishes.

### `get_player_node()`
Returns the current player node.

## Usage

1. Attach this script to a `CharacterBody2D` node in your Godot scene.
2. Configure the player properties (speed, friction, attack damage, etc.) in the Godot editor.
3. Ensure the necessary nodes (like `AnimatedSprite2D` and `RayCast2D`) are present in the scene for the script to function properly.

## Example

```gdscript
# Example usage of the player script in another script
var player = $PlayerNode

func _process(delta):
	if Input.is_action_just_pressed("attack"):
		player.attack()  # Call the attack function in the player script
