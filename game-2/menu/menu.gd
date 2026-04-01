extends VBoxContainer

func _ready():
	set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	$Start.grab_focus()
	$Start.add_theme_font_size_override("font_size", 16)
	$Quit.add_theme_font_size_override("font_size", 16)
	$Start.custom_minimum_size = Vector2(200, 50)
	$Quit.custom_minimum_size = Vector2(200, 50)
	$Start.size = Vector2(150, 40)
	$Quit.size = Vector2(150, 40)

func _on_quit_pressed() -> void:
	get_tree().quit()

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://main level/main_level.tscn")
