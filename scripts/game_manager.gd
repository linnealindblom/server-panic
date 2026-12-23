extends Node

signal stats_changed
signal game_ended(won: bool)

const start_money: int = 90

var money: int = start_money
var health: int = 100
var income: int = 0

var game_over: bool = false

signal incident_occurred(message: String)

var income_multiplier: float = 1.0

func announce_incident(message: String) -> void:
	incident_occurred.emit(message)
	AudioManager.play_sound(AudioManager.INCIDENT)

func try_purchase(price: int) -> bool:
	if game_over or money < price:
		return false

	money -= price
	stats_changed.emit()
	return true


func update_economy() -> void:
	if game_over:
		return

	var servers = get_tree().get_nodes_in_group("servers")
	var slots = get_tree().get_nodes_in_group("server_slots")

	var offline: int = 0
	var online: int = 0

	income = 0

	for server in servers:
		match server.state:
			Server.ServerState.ONLINE:
				income += 2
				online += 1

			Server.ServerState.WARNING:
				income += 1

			Server.ServerState.OFFLINE:
				offline += 1

	income = int(income * income_multiplier)
	money += income

	if offline > 0:
		health -= offline * 2
	elif online == servers.size() and online > 0:
		health += 1

	health = clampi(health, 0, 100)

	stats_changed.emit()

	if health <= 0:
		end_game(false)
	elif slots.size() > 0 and online == slots.size():
		end_game(true)


func end_game(won: bool) -> void:
	game_over = true
	game_ended.emit(won)
	get_tree().paused = true


func reset() -> void:
	money = start_money
	health = 100
	income = 0
	income_multiplier = 1.0
	game_over = false
	get_tree().paused = false
