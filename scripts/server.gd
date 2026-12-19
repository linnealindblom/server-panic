extends StaticBody2D

@onready var label: Label = $InteractionLabel

var player_nearby: bool = false


func _ready() -> void:
	label.hide()


func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_nearby = true
		label.show()


func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_nearby = false
		label.hide()
