extends CanvasLayer

@onready var money_label: Label = $MarginContainer/VBoxContainer/HBoxContainer/MoneyLabel
@onready var income_label: Label = $MarginContainer/VBoxContainer/HBoxContainer/IncomeLabel
@onready var servers_label: Label = $MarginContainer/VBoxContainer/HBoxContainer/ServersLabel
@onready var health_label: Label = $MarginContainer/VBoxContainer/HealthLabel
@onready var health_bar: ProgressBar = $MarginContainer/VBoxContainer/HealthBar


func _ready() -> void:
	GameManager.stats_changed.connect(update_hud)
	update_hud()


func update_hud() -> void:
	money_label.text = "$%d" % GameManager.money
	income_label.text = "+$%d/s" % GameManager.income

	health_label.text = "System Health: %d%%" % GameManager.health
	health_bar.value = GameManager.health

	var servers = get_tree().get_nodes_in_group("servers")
	var slots = get_tree().get_nodes_in_group("server_slots")

	servers_label.text = "Servers: %d/%d" % [
		servers.size(),
		slots.size()
	]
