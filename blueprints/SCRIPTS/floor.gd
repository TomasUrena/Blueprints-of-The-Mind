
extends Node2D

@export var room_size: Vector2 = Vector2(10000,10000)
@export var cell_size: int = 32
@export var meters_per_cell: float = 0.5

# This function is to draw the floor of the canvas 
# With its color and grid lines
func _draw() -> void:
	draw_rect(
		Rect2(Vector2.ZERO, room_size),
		Color("#e8e1d5")
	)
	for x in range(0, int(room_size.x) + 1, cell_size):
		draw_line(
			Vector2(x, 0),
			Vector2(x, room_size.y),
			Color("#b8b2a8"),
			1.0
		)
	for y in range(0, int(room_size.y) + 1, cell_size):
		draw_line(
			Vector2(0, y),
			Vector2(room_size.x, y),
			Color("#b8b2a8"),
			1.0
		)
	var font = ThemeDB.fallback_font
	var font_size = 12
	var step = cell_size * 2
	for x in range(0, int(room_size.x), step):
		var meters = float(x / cell_size) * meters_per_cell
		draw_string(
			font,
			Vector2(x + 3, 14),
			"%.1f m" % meters,
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			font_size,
			Color("#514a42")
		)
	for y in range(step, int(room_size.y), step):
		var meters = float(y / cell_size) * meters_per_cell
		draw_string(
			font,
			Vector2(3, y - 3),
			"%.1f m" % meters,
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			font_size,
			Color("#514a42")
		)
