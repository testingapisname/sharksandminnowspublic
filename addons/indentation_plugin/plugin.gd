@tool
extends EditorPlugin

var indentation_style : String = "spaces"
var spaces_per_tab : int = 4
var editor_interface : EditorInterface = null
var code_edit : CodeEdit = null  # Use CodeEdit instead of TextEditor

# This method is called when the plugin is loaded into the editor.
func _enter_tree():
	print("Plugin is active")

	# Load settings from project settings
	indentation_style = ProjectSettings.get_setting("text_editor/indentation_style", "spaces")
	spaces_per_tab = ProjectSettings.get_setting("text_editor/spaces_per_tab", 4)

	print("Indentation Style: ", indentation_style)
	print("Spaces per Tab: ", spaces_per_tab)

	# Access the current active editor interface
	editor_interface = get_editor_interface()
	var editor_viewport = editor_interface.get_editor_viewport()

	# Ensure that there is a CodeEdit node in the viewport
	code_edit = editor_viewport.get_node("EditorCodeEdit")  # CodeEdit is a node under the EditorViewport
	if code_edit:
		print("CodeEdit found!")
		# Connect the text_changed signal to handle changes in the text editor
		code_edit.connect("text_changed", self, "_on_text_changed")  # Correct connection syntax
	else:
		print("CodeEdit node not found!")

# This method will be triggered whenever the text changes.
func _on_text_changed():
	if code_edit:
		# Get the current content in the editor
		var content = code_edit.text
		var reformatted_content = content

		# Apply reformatting based on the indentation style
		if indentation_style == "spaces":
			var space_string = " ".repeat(spaces_per_tab)  # Repeat spaces as per the setting
			reformatted_content = content.replace("\t", space_string)  # Replace tabs with spaces
		elif indentation_style == "tabs":
			var space_string = " ".repeat(spaces_per_tab)  # Repeat spaces as per the setting
			reformatted_content = content.replace(space_string, "\t")  # Replace spaces with tabs

		# Set the reformatted content back into the editor
		if reformatted_content != content:
			code_edit.text = reformatted_content  # Apply the reformatted text
