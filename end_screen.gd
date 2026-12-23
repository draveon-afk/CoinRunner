extends CanvasLayer

@onready var result_label: Label = %ResultLabel
@onready var final_score_label: Label = %FinalScoreLabel
@onready var restart_button: Button = %RestartButton
@onready var menu_button: Button = %MenuButton

func _ready() -> void:
	hide()
	restart_button.pressed.connect(_on_restart_pressed)
	menu_button.pressed.connect(_on_menu_pressed)

# Called by main.gd to show the screen.
func show_result(message: String, score: int) -> void:
	result_label.text = message
	final_score_label.text = "Score: %d" % score
	show()
	get_tree().paused = true  # freeze the game behind the screen

func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()

func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://main_menu.tscn")
