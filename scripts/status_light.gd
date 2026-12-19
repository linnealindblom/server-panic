extends Node2D

var color: Color = Color.GREEN

func _draw() -> void:
	draw_circle(Vector2.ZERO, 10.0, color)

func set_color(new_color: Color) -> void:
	color = new_color
	queue_redraw()
