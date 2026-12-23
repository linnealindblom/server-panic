class_name ServerSlot
extends Node2D

@export var server_prefab: PackedScene
@export var price: int = 100
@export var starts_occupied: bool = false

@onready var placeholder: Sprite2D = $Sprite2D
@onready var label: Label = $InteractionLabel

var occupied: bool = false
var server: Server = null

func _ready() -> void:
	label.hide()
	label.text = "[E] Buy server - $%d" % price

	add_to_group("server_slots")
	if starts_occupied:
		spawn_server()
		


func spawn_server() -> void:
	if occupied or server_prefab == null:
		return

	server = server_prefab.instantiate() as Server
	add_child(server)
	server.position = Vector2.ZERO

	occupied = true
	placeholder.hide()
	label.hide()
	GameManager.stats_changed.emit()

func buy_server() -> void:
	if occupied or server_prefab == null:
		return

	if GameManager.try_purchase(price):
		spawn_server()
		AudioManager.play_sound(AudioManager.PURCHASE)
	else:
		AudioManager.play_sound(AudioManager.DENIED)

func set_selected(selected: bool) -> void:
	label.visible = selected and not occupied

func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body is Player and not occupied:
		body.update_server_slot(self)

func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body is Player:
		body.remove_server_slot(self)
