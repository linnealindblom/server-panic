extends StaticBody2D

enum ServerState{
	ONLINE,
	WARNING,
	OFFLINE
}

@onready var label: Label = $InteractionLabel

var player_nearby: bool = false
var state: ServerState = ServerState.OFFLINE

@export var min_failure_time: float = 5.0
@export var max_failure_time: float = 20.0

@onready var failure_timer: Timer = $FailureTimer

func _ready() -> void:
	label.hide()
	start_failure_timer()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and player_nearby:
		repair()

func repair() -> void:
	if state != ServerState.ONLINE:
		state = ServerState.ONLINE
		update_label()
		start_failure_timer()
		print("Server repaired!")
		
func update_label() -> void:
	if state == ServerState.ONLINE:
		label.text = "Server online"
	else:
		label.text = "[E] Repair Server"

func _on_interaction_area_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		player_nearby = true
		label.show()


func _on_interaction_area_body_exited(body: Node2D) -> void:
	if body.name == "Player":
		player_nearby = false
		label.hide()

func start_failure_timer() -> void:
	var time = randf_range(min_failure_time, max_failure_time)
	failure_timer.start(time)

func _on_failure_timer_timeout() -> void:
	state = ServerState.OFFLINE
	update_label()
	print("Server failure!")
	
