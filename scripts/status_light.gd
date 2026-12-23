extends Node2D

@export var radius: float = 8.0

var color: Color = Color.GREEN
var blink_interval: float = 0.0
var elapsed_time: float = 0.0
var light_on: bool = true


func _ready() -> void:
	set_process(false)


func _process(delta: float) -> void:
	elapsed_time += delta

	if elapsed_time >= blink_interval:
		elapsed_time -= blink_interval
		light_on = not light_on
		queue_redraw()


func _draw() -> void:
	if light_on:
		draw_circle(Vector2.ZERO, radius, color)
	else:
		draw_circle(Vector2.ZERO, radius, color.darkened(0.85))


func set_color(new_color: Color, interval: float = 0.0) -> void:
	color = new_color
	blink_interval = interval

	elapsed_time = 0.0
	light_on = true

	set_process(blink_interval > 0.0)
	queue_redraw()
