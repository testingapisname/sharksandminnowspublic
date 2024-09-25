extends Control


# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var hearts = 3: set = set_hearts
var max_hearts = 3: set = set_max_hearts

@onready var label = $Label

func set_hearts(value):
	hearts = clamp(value,0,max_hearts)

# Called when the node enters the scene tree for the first time.
func _ready():
	self.max_hearts = SharkStats.health
	$Label.text = "HP: " + str(self.max_hearts)
	
func _process(delta):
	$Label.text = "HP: " + str(SharkStats.health)
func set_max_hearts(value):
	max_hearts = max(value,3)
# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
