extends Area2D

signal reached  # sent when the player touches the flag

func _ready() -> void:
	add_to_group("goal")
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		reached.emit()
