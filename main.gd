extends Node2D

var score: int = 0
var game_over: bool = false

@onready var score_label: Label = $UI/ScoreLabel
@onready var end_screen: CanvasLayer = $EndScreen
@onready var coin_sound: AudioStreamPlayer2D = $coinsound
@onready var death_sound: AudioStreamPlayer2D = $deathsound
@onready var win_sound: AudioStreamPlayer2D = $winsound

func _ready() -> void:
	# Listen to every coin, enemy and goal in the level.
	for coin in get_tree().get_nodes_in_group("coins"):
		coin.collected.connect(_on_coin_collected)
	for enemy in get_tree().get_nodes_in_group("enemies"):
		enemy.player_hit.connect(_on_player_hit)
	for goal in get_tree().get_nodes_in_group("goal"):
		goal.reached.connect(_on_goal_reached)

func _physics_process(_delta: float) -> void:
	# Lose if the player falls far below the level (y grows downward).
	var player := get_tree().get_first_node_in_group("player")
	if player and player.position.y > 800:
		_lose()

func _on_coin_collected() -> void:
	score += 1
	score_label.text = "Score: %d" % score
	coin_sound.play()

func _on_player_hit() -> void:
	_lose()

func _on_goal_reached() -> void:
	if game_over:
		return
	game_over = true
	win_sound.play()
	end_screen.show_result("You Win!", score)

func _lose() -> void:
	if game_over:
		return
	game_over = true
	death_sound.play()
	end_screen.show_result("Game Over", score)
