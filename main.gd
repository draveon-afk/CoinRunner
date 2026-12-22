extends Node2D

var score: int = 0

# $UI/ScoreLabel is the path to the label in the scene tree.
@onready var score_label: Label = $UI/ScoreLabel

func _ready() -> void:
	# Listen to every coin's "collected" signal.
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.collected.connect(_on_coin_collected)

func _on_coin_collected() -> void:
	score += 1
	score_label.text = "Score: %d" % score
