extends CharacterBody2D

# @export makes these editable in the Inspector without touching code.
@export var speed: float = 220.0      # horizontal speed, pixels per second
@export var gravity: float = 1200.0   # downward acceleration, pixels per second squared

func _physics_process(delta: float) -> void:
	# Gravity: accelerate downward only while in the air.
	if not is_on_floor():
		velocity.y += gravity * delta

	# Returns -1 (left), 0 (none), or 1 (right).
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed

	# Moves the body by velocity and stops at solid collisions.
	move_and_slide()
