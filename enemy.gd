extends Area2D

signal player_hit  # sent when the player touches this enemy

@export var speed: float = 80.0            # pixels per second
@export var patrol_distance: float = 120.0 # how far it walks from its start in each direction

var direction: int = 1   # 1 = right, -1 = left
var start_x: float       # where the enemy started

@onready var sprite: Sprite2D = $Sprite

func _ready() -> void:
	add_to_group("enemies")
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
	if body.is_in_group("player"):
		player_hit.emit()
