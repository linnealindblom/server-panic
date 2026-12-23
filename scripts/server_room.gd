extends Node2D

func _on_economy_timer_timeout() -> void:
	GameManager.update_economy()

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_N:
			GameManager.end_game(true)

		elif event.keycode == KEY_M:
			GameManager.end_game(false)
