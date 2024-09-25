extends Area2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
var tilemap
var tree_tilemap

# Spawner variables
@export var spawn_area : Rect2 = Rect2(50, 150, 700, 700)

# Random number generator
var rng = RandomNumberGenerator.new()
