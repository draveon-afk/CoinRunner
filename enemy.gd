extends Area2D

@export var speed: float = 80.0            # pixels per second
@export var patrol_distance: float = 120.0 # how far it walks from its start in each direction

var direction: int = 1   # 1 = right, -1 = left
var start_x: float       # where the enemy started

func _ready() -> void:
	start_x = position.x
	body_entered.connect(_on_body_entered)

func _physics_process(delta: float) -> void:
	position.x += direction * speed * delta

	# Turn around when too far from the start point.
	var offset := position.x - start_x
	if offset > patrol_distance:
		direction = -1
	elif offset < -patrol_distance:
		direction = 1

func _on_body_entered(body: Node2D) -> void:
	# Only the player is dangerous to touch.
	if body.is_in_group("player"):
		get_tree().reload_current_scene()  # restart the level (temporary)
