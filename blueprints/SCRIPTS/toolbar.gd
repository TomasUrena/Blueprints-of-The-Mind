extends Control

signal changedColor(Color)
signal textMode
signal drawMode
signal rectMode
signal circMode
signal save(String)
signal movement(bool)

@onready var save_file_dialog: FileDialog = $FileDialog

func _ready() -> void:
	$FileDialog.visible = false 
	$COLOR/ICON.modulate = $COLOR.color.inverted()

func _process(_delta: float) -> void:
	pass

func _on_color_color_changed(color: Color) -> void:
	changedColor.emit(color)
	$COLOR/ICON.modulate = $COLOR.color.inverted()

func _on_save_pressed() -> void:
	$FileDialog.visible = true
	save_file_dialog.file_mode = FileDialog.FILE_MODE_SAVE_FILE
	save_file_dialog.access = FileDialog.ACCESS_FILESYSTEM
	save_file_dialog.current_file = "my_design.png" 
	movement.emit(false)

func _on_file_dialog_confirmed() -> void:
	save.emit(save_file_dialog.current_path)

func _on_square_toggled(toggled_on: bool) -> void:
	if toggled_on:
		rectMode.emit()

func _on_draw_toggled(toggled_on: bool) -> void:
	if toggled_on:
		drawMode.emit()

func _on_text_toggled(toggled_on: bool) -> void:
	if toggled_on:
		textMode.emit()

func _on_circle_toggled(toggled_on: bool) -> void:
	if toggled_on:
		circMode.emit()


func _on_file_dialog_canceled() -> void:
	movement.emit(true)
	pass # Replace with function body.
