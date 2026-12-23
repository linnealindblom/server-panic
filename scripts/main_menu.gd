extends Control

@onready var start_button: Button = $CenterContainer/VBoxContainer/StartButton
@onready var quit_button: Button = $CenterContainer/VBoxContainer/QuitButton


func _ready() -> void:
	start_button.pressed.connect(start_game)
	quit_button.pressed.connect(quit_game)


func start_game() -> void:
	GameManager.reset()
	get_tree().change_scene_to_file("res://scenes/Server_Room.tscn")


func quit_game() -> void:
	get_tree().quit()
