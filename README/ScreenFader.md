# Fade Animation Script

This script provides a fade-in and fade-out animation for a `TextureRect` node in a Godot game. It allows for smooth transitions by adjusting the alpha value of the texture.

## Features

- **Fade In**: Gradually changes the alpha value from 0 to 1 over a specified duration.
- **Fade Out**: Gradually changes the alpha value from 1 to 0 over a specified duration and hides the node after the animation.

## Signals

- `animation_finished`: Emitted when the fade animation is complete.

## Variables

- `@export var duration_fade_in`: Duration of the fade-in animation (default: 2.5 seconds).
- `@export var duration_fade_out`: Duration of the fade-out animation (default: 5.5 seconds).
- `var is_playing`: Indicates whether a fade animation is currently in progress.

## Functions

### `_ready()`
Initializes the `modulate` color to fully opaque (alpha = 1).

### `fade_in() -> void`
Gradually fades in the texture by changing its alpha value from 0 to 1 over the `duration_fade_in`. Emits the `animation_finished` signal upon completion.

### `fade_out(is_delayed: bool = false) -> void`
Gradually fades out the texture by changing its alpha value from 1 to 0 over the `duration_fade_out`, then hides the node. Emits the `animation_finished` signal upon completion.

## Usage

1. Attach this script to a `TextureRect` node in your Godot scene.
2. Call the `fade_in()` method to initiate a fade-in animation.
3. Call the `fade_out()` method to initiate a fade-out animation.

## Example

```gdscript
# Example usage in another script
var fade_effect = $YourFadeTextureRectNode

func _on_SomeEvent():
	fade_effect.fade_in()

func _on_AnotherEvent():
	fade_effect.fade_out()
