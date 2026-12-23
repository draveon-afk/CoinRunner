extends CharacterBody2D

@export var speed: float = 220.0          # horizontal speed, pixels/second
@export var gravity: float = 1200.0       # downward acceleration, pixels/second^2
@export var jump_velocity: float = -480.0 # initial upward speed (negative = up)
@export var jump_cut: float = 0.4         # fraction of upward speed kept when jump is released early
@export var coyote_time: float = 0.1      # seconds you can still jump after leaving the ground

var coyote_timer: float = 0.0             # counts down while in the air
@onready var jump_sound: AudioStreamPlayer2D = $jumpsound
@onready var sprite: Sprite2D = $Sprite

func _physics_process(delta: float) -> void:
	# Refill the coyote timer on the ground; count it down and apply gravity in the air.
	if is_on_floor():
		coyote_timer = coyote_time
	else:
		coyote_timer -= delta
		velocity.y += gravity * delta

	# Jump: allowed while the coyote timer is still positive.
	if Input.is_action_just_pressed("jump") and coyote_timer > 0.0:
		velocity.y = jump_velocity
		coyote_timer = 0.0  # prevents a second jump in mid-air
		jump_sound.play()
		
	# Variable height: releasing early while still rising cuts the jump short.
	if Input.is_action_just_released("jump") and velocity.y < 0.0:
		velocity.y *= jump_cut

	# Horizontal movement (from Milestone 2).
	var direction := Input.get_axis("move_left", "move_right")
	velocity.x = direction * speed
	
	if direction != 0.0:
		sprite.flip_h = direction < 0.0
	
	move_and_slide()
