class_name Server
extends StaticBody2D

enum ServerState {
	ONLINE,
	WARNING,
	OFFLINE
}

@export var min_failure_time: float = 5.0
@export var max_failure_time: float = 20.0

@export var warning_repair_time: float = 0.75
@export var offline_repair_time: float = 2.0

@onready var failure_timer: Timer = $FailureTimer
@onready var label: Label = $InteractionLabel
@onready var status_light = $StatusLight
@onready var repair_bar: ProgressBar = $RepairBar

var state: ServerState = ServerState.OFFLINE
var is_selected: bool = false


func _ready() -> void:
	label.hide()
	repair_bar.hide()

	add_to_group("servers")

	state = ServerState.ONLINE
	update_server_status()
	start_failure_timer()


#######################
# SERVER STATE
#######################

func update_server_status() -> void:
	update_status_light()
	update_interaction_label()


func update_status_light() -> void:
	match state:
		ServerState.ONLINE:
			status_light.set_color(Color.GREEN)

		ServerState.WARNING:
			status_light.set_color(Color.YELLOW, 0.6)

		ServerState.OFFLINE:
			status_light.set_color(Color.RED, 0.2)


#######################
# SERVER FAILURE
#######################

func start_failure_timer() -> void:
	var time = randf_range(min_failure_time, max_failure_time)
	failure_timer.start(time)


func _on_failure_timer_timeout() -> void:
	match state:
		ServerState.ONLINE:
			trigger_warning()

		ServerState.WARNING:
			trigger_failure()

func trigger_warning() -> void:
	if state != ServerState.ONLINE:
		return

	state = ServerState.WARNING
	update_server_status()
	start_failure_timer()


func trigger_failure() -> void:
	if state == ServerState.OFFLINE:
		return

	AudioManager.play_sound(AudioManager.FAILURE, -15.0)
	state = ServerState.OFFLINE
	failure_timer.stop()
	update_server_status()

#######################
# REPAIR
#######################

func repair() -> void:
	if state == ServerState.ONLINE:
		return

	state = ServerState.ONLINE

	hide_repair_progress()
	update_server_status()
	start_failure_timer()

	AudioManager.play_sound(AudioManager.REPAIR)
	print("Server repaired!")


func get_repair_duration() -> float:
	match state:
		ServerState.WARNING:
			return warning_repair_time

		ServerState.OFFLINE:
			return offline_repair_time

		_:
			return 0.0


func show_repair_progress(progress: float) -> void:
	if not is_selected or state == ServerState.ONLINE:
		hide_repair_progress()
		return

	repair_bar.value = clampf(progress, 0.0, 1.0) * 100.0
	repair_bar.show()

	update_interaction_label()


func hide_repair_progress() -> void:
	repair_bar.hide()
	repair_bar.value = 0.0

	update_interaction_label()


#######################
# INTERACTION UI
#######################

func set_selected(selected: bool) -> void:
	is_selected = selected

	if not is_selected:
		hide_repair_progress()
	else:
		update_interaction_label()


func update_interaction_label() -> void:
	if not is_selected or state == ServerState.ONLINE:
		label.hide()
		return

	if repair_bar.visible:
		label.text = "Repairing..."
	else:
		label.text = "[Hold E] Repair"

	label.show()


#######################
# INTERACTION AREA
#######################

func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body is Player:
		body.add_nearby_server(self)


func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body is Player:
		body.remove_nearby_server(self)
