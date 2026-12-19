extends StaticBody2D

enum ServerState{
	ONLINE,
	WARNING,
	OFFLINE
}

@export var min_failure_time: float = 5.0
@export var max_failure_time: float = 20.0

@onready var failure_timer: Timer = $FailureTimer

@onready var label: Label = $InteractionLabel
@onready var status_light = $StatusLight

var player_nearby: bool = false
var state: ServerState = ServerState.OFFLINE

func _ready() -> void:
	label.hide()
	state = ServerState.ONLINE
	update_server_status()
	start_failure_timer()	

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact") and player_nearby:
		repair()

func repair() -> void:
	if state != ServerState.ONLINE:
		state = ServerState.ONLINE
		update_server_status()
		start_failure_timer()	
		print("Server repaired!")
		
func update_server_status() -> void:
	update_label()
	update_status_light()	
		
func update_label() -> void:
	if state == ServerState.ONLINE:
		label.text = "Server online"
	else:
		label.text = "[E] Repair Server"

func update_status_light() -> void:
	match state:
		ServerState.ONLINE:
			status_light.set_color(Color.GREEN)
		ServerState.WARNING:
			status_light.set_color(Color.YELLOW)
		ServerState.OFFLINE:
			status_light.set_color(Color.RED)

#######################
# INTERACTIONS
#######################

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
	if state == ServerState.ONLINE:
		state = ServerState.WARNING
		start_failure_timer()	
		print("Server problem!")
	else:
		state = ServerState.OFFLINE
		print("Server failure!")
		
	update_server_status()
