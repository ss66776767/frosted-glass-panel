@tool
class_name FrostedGlassPanel
extends Panel

@export var shadow_color: Color = Color("8c8c8c14"):
	set(value):
		shadow_color = value
		var original_style_box: StyleBoxFlat = $ShadowPanel.get_theme_stylebox("panel")
		var new_style_box: StyleBoxFlat = original_style_box.duplicate()
		new_style_box.shadow_color = value
		$ShadowPanel.add_theme_stylebox_override("panel", new_style_box)

@export var foreground_color: Color = Color("e3e9e266"):
	set(value):
		foreground_color = value
		var original_style_box: StyleBoxFlat = $ForegroundColorPanel.get_theme_stylebox("panel")
		var new_style_box: StyleBoxFlat = original_style_box.duplicate()
		new_style_box.bg_color = value
		$ForegroundColorPanel.add_theme_stylebox_override("panel", new_style_box)
