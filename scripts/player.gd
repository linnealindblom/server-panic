extends CharacterBody2D

@export var speed: float = 300.0

@onready var sprite = $AnimatedSprite2D
var facing: String = "down"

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

	velocity = dir.normalized() * speed

	velocity = dir * speed
	update_animation(dir)

	move_and_slide()
	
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
