extends CanvasLayer

@onready var resume_button: Button = $CenterContainer/VBoxContainer/ResumeButton
@onready var menu_button: Button = $CenterContainer/VBoxContainer/MenuButton

func _ready() -> void:
	hide()  # hidden until the player pauses
	resume_button.pressed.connect(toggle_pause)
	menu_button.pressed.connect(_on_menu_pressed)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		toggle_pause()

func toggle_pause() -> void:
	if $"../EndScreen".visible:
		return
	get_tree().paused = not get_tree().paused
	visible = get_tree().paused

func _on_menu_pressed() -> void:
	get_tree().paused = false  # always unpause before leaving, or the next scene starts frozen
	get_tree().change_scene_to_file("res://main_menu.tscn")
