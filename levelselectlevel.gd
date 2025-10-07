extends Control
signal level_changed(level_name)

# If your buttons live under a specific container, drag it here in the Inspector.
@export var buttons_root_path: NodePath
var buttons_root: Node

# Map button labels → scene names
const NAME_MAP := {
	"Level One":  {"scene": "OneLevel",    "id": 1},
	"Level Two":  {"scene": "TwoLevel",    "id": 2},
	"Level Three":{"scene": "ThreeLevel",  "id": 3},
	"Level Four": {"scene": "FourthLevel", "id": 4},
	"Level Five": {"scene": "FifthLevel",  "id": 5},  # only if you have this scene
}

func _ready() -> void:
	if buttons_root_path != NodePath():
		buttons_root = get_node_or_null(buttons_root_path)
	else:
		buttons_root = self

	if buttons_root == null:
		push_error("LevelSelect: buttons_root_path is not set or invalid.")
		return

	# Wire every Button we can find under the root
	for b in buttons_root.get_children():
		if b is Button:
			_wire_button(b)
		elif b is Control:
			for c in b.get_children():
				if c is Button:
					_wire_button(c)


func _wire_button(btn: Button) -> void:
	var label := btn.text.strip_edges()
	if not NAME_MAP.has(label):
		print("LevelSelect: ignoring button with text:", label)
		return

	var info = NAME_MAP[label]
	btn.pressed.connect(func ():
		print("▶️ LevelSelect pressed:", label, "→", info.scene)
		if Engine.has_singleton("Level") and Level.has_variable("level_parameters"):
			Level.level_parameters.currentLevel = info.id
			print("ℹ️ Set Level.level_parameters.currentLevel =", info.id)
		emit_signal("level_changed", info.scene)
	)
