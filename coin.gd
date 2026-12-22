extends Area2D

# Message sent to anyone listening when the player picks this coin up.
signal collected

func _ready() -> void:
	# Run _on_body_entered whenever a physics body enters this area.
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	# Ignore anything that isn't the player (e.g. enemies later).
	if body.is_in_group("player"):
		collected.emit()
		queue_free()  # removes the coin from the game
