extends Node

enum IncidentType {
	OVERHEATING,
	POWER_FAILURE,
	DDOS
}

@export var min_incident_time: float = 25.0
@export var max_incident_time: float = 40.0

@onready var incident_timer: Timer = $IncidentTimer
@onready var ddos_timer: Timer = $DDoSTimer


func _ready() -> void:
	incident_timer.timeout.connect(trigger_incident)
	ddos_timer.timeout.connect(end_ddos)

	start_incident_timer()


func start_incident_timer() -> void:
	incident_timer.start(
		randf_range(min_incident_time, max_incident_time)
	)


func trigger_incident() -> void:
	var incident = IncidentType.values().pick_random()

	match incident:
		IncidentType.OVERHEATING:
			trigger_overheating()

		IncidentType.POWER_FAILURE:
			trigger_power_failure()

		IncidentType.DDOS:
			trigger_ddos()

	start_incident_timer()


func trigger_overheating() -> void:
	var servers = get_tree().get_nodes_in_group("servers")

	var candidates = servers.filter(
		func(server): return server.state == Server.ServerState.ONLINE
	)

	if candidates.is_empty():
		return

	candidates.shuffle()

	for i in range(mini(2, candidates.size())):
		candidates[i].trigger_warning()

	GameManager.announce_incident("OVERHEATING DETECTED!")


func trigger_power_failure() -> void:
	var servers = get_tree().get_nodes_in_group("servers")

	var candidates = servers.filter(
		func(server): return server.state != Server.ServerState.OFFLINE
	)

	if candidates.is_empty():
		return

	candidates.pick_random().trigger_failure()

	GameManager.announce_incident("POWER FAILURE!")


func trigger_ddos() -> void:
	GameManager.income_multiplier = 0.5
	ddos_timer.start()

	GameManager.announce_incident("DDoS ATTACK - INCOME REDUCED!")


func end_ddos() -> void:
	GameManager.income_multiplier = 1.0

	GameManager.announce_incident("DDoS ATTACK MITIGATED!")


func _on_incident_timer_timeout() -> void:
	pass # Replace with function body.


func _on_d_do_s_timer_timeout() -> void:
	pass # Replace with function body.
