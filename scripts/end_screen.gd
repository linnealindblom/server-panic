extends CanvasLayer

@onready var overlay: ColorRect = $Overlay
@onready var title_label: Label = $Overlay/CenterContainer/PanelContainer/VBoxContainer/TitleLabel
@onready var description_label: Label = $Overlay/CenterContainer/PanelContainer/VBoxContainer/DescriptionLabel
@onready var restart_button: Button = $Overlay/CenterContainer/PanelContainer/VBoxContainer/RestartButton


func _ready() -> void:
	overlay.hide()

	GameManager.game_ended.connect(show_end_screen)
	restart_button.pressed.connect(restart_game)


func show_end_screen(won: bool) -> void:
	if won:
		title_label.text = "MISSION COMPLETE"
		description_label.text = "Your data center is fully operational!"
		restart_button.text = "Play Again"
		AudioManager.play_sound(AudioManager.VICTORY)
	else:
		title_label.text = "SYSTEM FAILURE"
		description_label.text = "Your data center has collapsed!"
		restart_button.text = "Try Again"
		AudioManager.play_sound(AudioManager.GAME_OVER)

	overlay.show()


func restart_game() -> void:
	GameManager.reset()
	get_tree().reload_current_scene()
