extends CanvasLayer

@onready var level_label: Label = $Panel/VBoxContainer/LevelLabel
@onready var continue_btn: Button = $Panel/VBoxContainer/ContinueButton

func _ready() -> void:
	level_label.text = "Level %d Complete!" % GameManager.current_level
	process_mode = Node.PROCESS_MODE_ALWAYS
	GameManager.set_paused(true)

func show_complete() -> void:
	visible = true

func _on_continue_pressed() -> void:
	GameManager.set_paused(false)
	GameManager.next_level()

func _on_restart_pressed() -> void:
	GameManager.set_paused(false)
	GameManager.load_current_level()
