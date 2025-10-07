extends Node


func _ready():
	# Define "text_editor/indentation_style" setting
	if not ProjectSettings.has_setting("text_editor/indentation_style"):
		ProjectSettings.set_setting("text_editor/indentation_style", "tabs")  # Default value
		ProjectSettings.add_property_info({
			"name": "text_editor/indentation_style",
			"type": TYPE_STRING,  # Use predefined global constant
			"hint": PROPERTY_HINT_ENUM,  # Dropdown enum
			"hint_string": "tabs,spaces",  # Dropdown options
			"usage": PROPERTY_USAGE_DEFAULT  # Editable in Project Settings
		})
	
	# Define "text_editor/spaces_per_tab" setting
	if not ProjectSettings.has_setting("text_editor/spaces_per_tab"):
		ProjectSettings.set_setting("text_editor/spaces_per_tab", 4)  # Default value
		ProjectSettings.add_property_info({
			"name": "text_editor/spaces_per_tab",
			"type": TYPE_INT,  # Use predefined global constant
			"hint": PROPERTY_HINT_RANGE,  # Numeric range
			"hint_string": "2,8",  # Range of acceptable values
			"usage": PROPERTY_USAGE_DEFAULT  # Editable in Project Settings
		})
	
	# Save settings to persist them
	ProjectSettings.save()
