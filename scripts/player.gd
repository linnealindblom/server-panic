class_name Player
extends CharacterBody2D

@export var speed: float = 300.0

@onready var sprite = $AnimatedSprite2D
var facing: String = "down"

var selected_server: Server = null
var selected_server_slot: ServerSlot = null

var nearby_servers: Array[Server] = []

var repair_progress: float = 0.0
var repair_target: Server = null

func _physics_process(_delta: float) -> void:
	var dir = Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	if abs(dir.x) > abs(dir.y):
		dir.y = 0.0
	else:
		dir.x = 0.0

	if repair_progress != 0:
		update_repair(_delta)
		return
		
	velocity = dir.normalized() * speed
	update_animation(dir)

	move_and_slide()
	update_selected_server()
	update_repair(_delta)
	
func update_animation(direction: Vector2) -> void:
	if direction == Vector2.ZERO:
		sprite.play("idle_" + facing)
		return

	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			facing = "right"
		else:
			facing = "left"
	else:
		if direction.y > 0:
			facing = "down"
		else:
			facing = "up"

	sprite.play("walk_" + facing)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("interact"):
		if selected_server == null and selected_server_slot != null:
			selected_server_slot.buy_server()

func update_selected_server() -> void:
	var closest = get_closest_server()

	if closest == selected_server:
		return

	if selected_server != null:
		selected_server.set_selected(false)

	selected_server = closest

	if selected_server != null:
		selected_server.set_selected(true)

func add_nearby_server(server: Server) -> void:
	if not nearby_servers.has(server):
		nearby_servers.append(server)

func remove_nearby_server(server: Server) -> void:
	nearby_servers.erase(server)

func get_closest_server() -> Server:
	var closest: Server = null
	var closest_distance: float = INF

	for server in nearby_servers:
		var distance = global_position.distance_to(
			server.global_position
		)

		if distance < closest_distance:
			closest_distance = distance
			closest = server

	return closest

func update_server_slot(server_slot: ServerSlot) -> void:
	if selected_server_slot == server_slot:
		return

	if selected_server_slot != null:
		selected_server_slot.set_selected(false)

	selected_server_slot = server_slot

	if selected_server_slot != null:
		selected_server_slot.set_selected(true)


func remove_server_slot(server_slot: ServerSlot) -> void:
	if selected_server_slot != null and selected_server_slot == server_slot:
		selected_server_slot.set_selected(false)
		selected_server_slot = null

func update_repair(delta: float) -> void:
	if not Input.is_action_pressed("interact") or selected_server == null:
		cancel_repair()
		return

	if repair_target != selected_server:
		cancel_repair()
		repair_target = selected_server

	var duration = repair_target.get_repair_duration()

	if duration <= 0.0:
		cancel_repair()
		return

	repair_progress += delta

	repair_target.show_repair_progress(
		clampf(repair_progress / duration, 0.0, 1.0)
	)

	if repair_progress >= duration:
		repair_target.repair()
		cancel_repair()

func cancel_repair() -> void:
	if is_instance_valid(repair_target):
		repair_target.hide_repair_progress()

	repair_progress = 0.0
	repair_target = null
