# Tilemap Spawner Script

This script is designed for an `Area2D` node in a Godot Engine project. It is responsible for spawning entities within a specified area and utilizes a random number generator to handle the spawning process.

## Features

- **Spawn Area**: Defines a rectangular area within which entities can be spawned.
- **Random Number Generation**: Utilizes a random number generator to facilitate randomization in spawning.

## Variables

### Tilemaps
- `var tilemap`: A reference to the tilemap where entities may be spawned.
- `var tree_tilemap`: A reference to another tilemap (usage depends on implementation).

### Spawner Variables
- `@export var spawn_area: Rect2`: Defines the rectangular area for spawning entities. Default value is set to `Rect2(50, 150, 700, 700)`.

### Random Number Generator
- `var rng`: An instance of `RandomNumberGenerator` used for generating random values.

## Usage

1. Attach this script to an `Area2D` node in your Godot scene.
2. Set up the `spawn_area` variable in the Godot editor to define where entities should spawn.
3. Utilize the `tilemap` and `tree_tilemap` variables for your specific spawning logic.

## Example

```gdscript
# Example usage within another script to spawn an entity
var entity = preload("res://path/to/Entity.tscn").instance()
var spawn_position = Vector2(rng.randf_range(spawn_area.position.x, spawn_area.position.x + spawn_area.size.x),
							  rng.randf_range(spawn_area.position.y, spawn_area.position.y + spawn_area.size.y))
entity.position = spawn_position
get_tree().current_scene.add_child(entity)
